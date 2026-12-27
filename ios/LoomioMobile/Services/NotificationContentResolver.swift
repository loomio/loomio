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
              let http = response as? HTTPURLResponse else {
            throw MobileAuthenticationError.invalidResponse
        }
        guard (200..<300).contains(http.statusCode) else {
            let error = try? JSONDecoder().decode(ExtensionServerError.self, from: data)
            let message = error?.errorDescription ?? "The Loomio host rejected the authentication request."
            let code = error?.error
            if http.statusCode == 401 {
                if request.url?.path == "/api/v1/mobile/token"
                    || code == "invalid_grant"
                    || code == "device_revoked"
                    || code == "invalid_client" {
                    throw MobileAuthenticationError.reauthenticationRequired(message)
                }
                if code == "invalid_token" {
                    throw MobileAuthenticationError.tokenExpired
                }
            }
            throw MobileAuthenticationError.server(message)
        }
        let decoder = JSONDecoder()
        if decodeISO8601Dates { decoder.dateDecodingStrategy = .iso8601 }
        return try decoder.decode(type, from: data)
    }
}

private struct ExtensionServerError: Decodable {
    let error: String
    let errorDescription: String?

    enum CodingKeys: String, CodingKey {
        case error
        case errorDescription = "error_description"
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
    let markNeedsReauthentication: @Sendable (UUID) -> Void
    let clearNeedsReauthentication: @Sendable (UUID) -> Void
    let transport: any NotificationActivityTransport
    let lockDirectory: URL?
    let now: @Sendable () -> Date

    init(
        loadHosts: @escaping @Sendable () -> [ConnectedHost] = { SharedAppGroup.loadSavedHosts() },
        loadCredential: @escaping @Sendable (UUID) throws -> StoredDeviceCredential? = { try KeychainCredentialStore.load(for: $0) },
        saveCredential: @escaping @Sendable (StoredDeviceCredential, UUID) throws -> Void = { try KeychainCredentialStore.save($0, for: $1) },
        markNeedsReauthentication: @escaping @Sendable (UUID) -> Void = { SharedAppGroup.markHostNeedsReauthentication($0) },
        clearNeedsReauthentication: @escaping @Sendable (UUID) -> Void = { SharedAppGroup.clearHostNeedsReauthentication($0) },
        transport: any NotificationActivityTransport = URLSessionNotificationTransport(),
        lockDirectory: URL? = nil,
        now: @escaping @Sendable () -> Date = { Date() }
    ) {
        self.loadHosts = loadHosts
        self.loadCredential = loadCredential
        self.saveCredential = saveCredential
        self.markNeedsReauthentication = markNeedsReauthentication
        self.clearNeedsReauthentication = clearNeedsReauthentication
        self.transport = transport
        self.lockDirectory = lockDirectory
        self.now = now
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
            let configuration = try await transport.configuration(for: host)
            let items = try await fetchLatestActivity(
                for: host,
                registrationID: registrationID,
                configuration: configuration
            )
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
        } catch let error as MobileAuthenticationError where error.isReauthenticationRequired {
            markNeedsReauthentication(host.id)
            return nil
        } catch {
            return nil
        }
    }

    private func fetchLatestActivity(
        for host: ConnectedHost,
        registrationID: UUID,
        configuration: MobileHostConfiguration
    ) async throws -> [ActivityItem] {
        if let credential = try loadCredential(host.id),
           credential.registrationID == registrationID,
           let cachedAccessToken = credential.validAccessToken(now: now()) {
            do {
                return try await transport.latestActivity(
                    accessToken: cachedAccessToken,
                    configuration: configuration
                )
            } catch MobileAuthenticationError.tokenExpired {
                let refreshedToken = try await refreshAccessToken(
                    for: host,
                    registrationID: registrationID,
                    ignoringCachedToken: cachedAccessToken
                )
                return try await transport.latestActivity(
                    accessToken: refreshedToken,
                    configuration: configuration
                )
            }
        }

        let accessToken = try await refreshAccessToken(
            for: host,
            registrationID: registrationID,
            ignoringCachedToken: nil
        )
        return try await transport.latestActivity(accessToken: accessToken, configuration: configuration)
    }

    private func refreshAccessToken(
        for host: ConnectedHost,
        registrationID: UUID,
        ignoringCachedToken: String?
    ) async throws -> String {
        // Keep the refresh + Keychain save atomic against extension expiration cancellation
        // so a rotated refresh token is not dropped before it reaches Keychain.
        let loadCredential = self.loadCredential
        let saveCredential = self.saveCredential
        let clearNeedsReauthentication = self.clearNeedsReauthentication
        let transport = self.transport
        let lockDirectory = self.lockDirectory
        let now = self.now

        return try await Task.detached(priority: .userInitiated) {
            try await CredentialRefreshLock.withLock(for: host.id, directory: lockDirectory) {
                guard let credential = try loadCredential(host.id),
                      credential.registrationID == registrationID else {
                    throw MobileAuthenticationError.invalidResponse
                }
                if let cached = credential.validAccessToken(now: now()),
                   cached != ignoringCachedToken {
                    return cached
                }
                let token = try await transport.refresh(host: host, credential: credential)
                let latestCredential = (try? loadCredential(host.id)) ?? credential
                try saveCredential(
                    latestCredential.updatingTokens(
                        deviceID: token.device.id,
                        accessToken: token.accessToken,
                        expiresIn: token.expiresIn,
                        refreshToken: token.refreshToken,
                        now: now()
                    ),
                    host.id
                )
                clearNeedsReauthentication(host.id)
                return token.accessToken
            }
        }.value
    }
}
