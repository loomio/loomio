import Foundation

struct ResolvedNotificationContent: Equatable, Sendable {
    let title: String
    let subtitle: String
    let body: String
    let destinationPath: String?
}

protocol NotificationActivityTransport: Sendable {
    func configuration(for host: ConnectedHost) async throws -> MobileHostConfiguration
    func refresh(host: ConnectedHost, credential: StoredDeviceCredential) async throws -> MobileTokenResponse
    func latestActivity(accessToken: String, configuration: MobileHostConfiguration) async throws -> [ActivityItem]
}

struct URLSessionNotificationTransport: NotificationActivityTransport {
    private static let clientID = "org.loomio.mobile.ios"
    private static let maximumResponseBytes = 65_536

    func configuration(for host: ConnectedHost) async throws -> MobileHostConfiguration {
        let proposal = ConnectionProposal(configURL: host.origin.appending(path: "api/v1/mobile/config"))
        var request = URLRequest(url: proposal.configURL)
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.cachePolicy = .reloadIgnoringLocalAndRemoteCacheData
        request.timeoutInterval = 10
        let config: MobileHostConfiguration = try await decode(MobileHostConfiguration.self, request: request)
        try config.validate(for: proposal)
        return config
    }

    func refresh(host: ConnectedHost, credential: StoredDeviceCredential) async throws -> MobileTokenResponse {
        var components = URLComponents()
        components.queryItems = [
            URLQueryItem(name: "grant_type", value: "refresh_token"),
            URLQueryItem(name: "client_id", value: Self.clientID),
            URLQueryItem(name: "refresh_token", value: credential.refreshToken)
        ]
        var request = URLRequest(url: host.origin.appending(path: "/api/v1/mobile/token"))
        request.httpMethod = "POST"
        request.httpBody = (components.percentEncodedQuery ?? "").data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.timeoutInterval = 10
        return try await decode(MobileTokenResponse.self, request: request)
    }

    func latestActivity(accessToken: String, configuration: MobileHostConfiguration) async throws -> [ActivityItem] {
        guard var components = URLComponents(
            url: configuration.activityEndpoint,
            resolvingAgainstBaseURL: false
        ) else { throw MobileAuthenticationError.invalidResponse }
        components.queryItems = [URLQueryItem(name: "limit", value: "5")]
        guard let url = components.url else { throw MobileAuthenticationError.invalidResponse }
        var request = URLRequest(url: url)
        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.timeoutInterval = 10
        let page: ActivityPage = try await decode(ActivityPage.self, request: request, decodeISO8601Dates: true)
        return page.activity
    }

    private func decode<T: Decodable>(
        _ type: T.Type,
        request: URLRequest,
        decodeISO8601Dates: Bool = false
    ) async throws -> T {
        let sessionConfig = URLSessionConfiguration.ephemeral
        sessionConfig.httpCookieStorage = nil
        sessionConfig.urlCache = nil
        let session = URLSession(configuration: sessionConfig, delegate: ExtensionNoRedirectDelegate.shared, delegateQueue: nil)
        defer { session.finishTasksAndInvalidate() }

        let (data, response) = try await session.data(for: request)
        guard data.count <= Self.maximumResponseBytes,
              let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            throw MobileAuthenticationError.invalidResponse
        }
        let decoder = JSONDecoder()
        if decodeISO8601Dates { decoder.dateDecodingStrategy = .iso8601 }
        return try decoder.decode(type, from: data)
    }
}

private final class ExtensionNoRedirectDelegate: NSObject, URLSessionTaskDelegate, @unchecked Sendable {
    static let shared = ExtensionNoRedirectDelegate()

    func urlSession(
        _ session: URLSession,
        task: URLSessionTask,
        willPerformHTTPRedirection response: HTTPURLResponse,
        newRequest request: URLRequest,
        completionHandler: @escaping @Sendable (URLRequest?) -> Void
    ) {
        completionHandler(nil)
    }
}

struct NotificationContentResolver: Sendable {
    let loadHosts: @Sendable () -> [ConnectedHost]
    let loadCredential: @Sendable (UUID) throws -> StoredDeviceCredential?
    let saveCredential: @Sendable (StoredDeviceCredential, UUID) throws -> Void
    let transport: any NotificationActivityTransport
    let lockDirectory: URL?

    init(
        loadHosts: @escaping @Sendable () -> [ConnectedHost] = { SharedAppGroup.loadSavedHosts() },
        loadCredential: @escaping @Sendable (UUID) throws -> StoredDeviceCredential? = { try KeychainCredentialStore.load(for: $0) },
        saveCredential: @escaping @Sendable (StoredDeviceCredential, UUID) throws -> Void = { try KeychainCredentialStore.save($0, for: $1) },
        transport: any NotificationActivityTransport = URLSessionNotificationTransport(),
        lockDirectory: URL? = nil
    ) {
        self.loadHosts = loadHosts
        self.loadCredential = loadCredential
        self.saveCredential = saveCredential
        self.transport = transport
        self.lockDirectory = lockDirectory
    }

    func resolve(registrationIDString: String?) async -> ResolvedNotificationContent? {
        guard let registrationIDString,
              let registrationID = UUID(uuidString: registrationIDString) else {
            return nil
        }

        let hosts = loadHosts()
        guard let host = hosts.first(where: { (try? loadCredential($0.id))?.registrationID == registrationID }) else {
            return nil
        }

        do {
            let (configuration, accessToken) = try await CredentialRefreshLock.withLock(
                for: host.id,
                directory: lockDirectory
            ) {
                guard let credential = try loadCredential(host.id),
                      credential.registrationID == registrationID else {
                    throw MobileAuthenticationError.invalidResponse
                }
                let configuration = try await transport.configuration(for: host)
                let token = try await transport.refresh(host: host, credential: credential)
                let latestCredential = (try? loadCredential(host.id)) ?? credential
                try saveCredential(
                    StoredDeviceCredential(
                        deviceID: token.device.id,
                        refreshToken: token.refreshToken,
                        apnsToken: latestCredential.apnsToken,
                        apnsEnvironment: latestCredential.apnsEnvironment,
                        registrationID: latestCredential.registrationID
                    ),
                    host.id
                )
                return (configuration, token.accessToken)
            }

            let items = try await transport.latestActivity(accessToken: accessToken, configuration: configuration)
            guard let item = items.first(where: { !$0.viewed }) ?? items.first else {
                return nil
            }

            let destinationPath = item.destination(on: host) != nil ? item.url : nil
            return ResolvedNotificationContent(
                title: item.displayTitle,
                subtitle: hosts.count > 1 ? host.displayName : "",
                body: item.notificationBody,
                destinationPath: destinationPath
            )
        } catch {
            return nil
        }
    }
}
