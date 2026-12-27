import Foundation
import Combine

@MainActor
protocol MobileAuthenticationProviding {
    func connect(using proposal: ConnectionProposal) async throws -> AuthenticatedConnection
    func configuration(for host: ConnectedHost) async throws -> MobileHostConfiguration
    func refresh(host: ConnectedHost, credential: StoredDeviceCredential) async throws -> MobileTokenResponse
    func pushRegistrationStatus(accessToken: String, configuration: MobileHostConfiguration) async throws -> Bool
    func registerPush(apnsToken: String, environment: String, accessToken: String, configuration: MobileHostConfiguration) async throws -> UUID
    func sendTestPush(accessToken: String, configuration: MobileHostConfiguration) async throws
    func activity(accessToken: String, configuration: MobileHostConfiguration, beforeID: Int?) async throws -> ActivityPage
    func markActivityViewed(id: Int, accessToken: String, configuration: MobileHostConfiguration) async throws
    func disconnect(host: ConnectedHost, credential: StoredDeviceCredential) async throws
}

@MainActor
struct DeviceCredentialAccess {
    var load: (UUID) throws -> StoredDeviceCredential?
    var loadAsync: (UUID) async throws -> StoredDeviceCredential?
    var save: (StoredDeviceCredential, UUID) async throws -> Void
    var delete: (UUID) async -> Void

    init(
        load: @escaping (UUID) throws -> StoredDeviceCredential?,
        loadAsync: ((UUID) async throws -> StoredDeviceCredential?)? = nil,
        save: @escaping (StoredDeviceCredential, UUID) async throws -> Void,
        delete: @escaping (UUID) async -> Void
    ) {
        self.load = load
        self.loadAsync = loadAsync ?? { try load($0) }
        self.save = save
        self.delete = delete
    }

    static let keychain = DeviceCredentialAccess(
        load: { try KeychainCredentialStore.load(for: $0) },
        loadAsync: { hostID in
            try await Task.detached(priority: .userInitiated) {
                try KeychainCredentialStore.load(for: hostID)
            }.value
        },
        save: { credential, hostID in
            try await Task.detached(priority: .userInitiated) {
                try KeychainCredentialStore.save(credential, for: hostID)
            }.value
        },
        delete: { hostID in
            await Task.detached(priority: .userInitiated) {
                KeychainCredentialStore.delete(for: hostID)
            }.value
        }
    )
}

/// Owns credentials, token rotation and UI state for exactly one server.
@MainActor
final class HostConnection: ObservableObject, Identifiable {
    private static let configurationCacheTTL: TimeInterval = 15 * 60
    private static let healthCheckInterval: TimeInterval = 15 * 60

    let host: ConnectedHost
    nonisolated var id: UUID { host.id }
    @Published private(set) var isDisconnecting = false
    @Published private(set) var isReconnecting = false
    @Published private(set) var needsReauthentication = false
    @Published private(set) var webSessionBootstrap: WebSessionBootstrap?
    @Published private(set) var pushRegistrationError: String?
    @Published private(set) var pushRegistered = false
    @Published private(set) var registrationID: UUID?
    @Published private(set) var isUpdatingPush = false
    @Published private(set) var activity: [ActivityItem] = []
    @Published private(set) var isLoadingActivity = false
    @Published private(set) var activityError: String?
    @Published private(set) var webDestination: URL?
    private let authentication: any MobileAuthenticationProviding
    private let credentials: DeviceCredentialAccess
    private let defaults: UserDefaults
    private let clearHostData: (ConnectedHost, UUID?) async -> Void
    private var isRegisteringPush = false
    private var isRemoved = false
    private var nextActivityBeforeID: Int?
    private var cachedConfiguration: MobileHostConfiguration?
    private var cachedConfigurationFetchedAt: Date?
    private var lastHealthCheckAt: Date?
    private var accessRefreshTask: Task<(MobileHostConfiguration, String), Error>?

    init(host: ConnectedHost, authentication: any MobileAuthenticationProviding, credentials: DeviceCredentialAccess,
         defaults: UserDefaults = SharedAppGroup.sharedDefaults(),
         clearHostData: @escaping (ConnectedHost, UUID?) async -> Void, bootstrap: WebSessionBootstrap? = nil) {
        self.host = host
        self.authentication = authentication
        self.credentials = credentials
        self.defaults = defaults
        self.clearHostData = clearHostData
        webSessionBootstrap = bootstrap
        if let credential = try? credentials.load(host.id) {
            registrationID = credential.registrationID
            pushRegistered = credential.apnsToken != nil
        }
        needsReauthentication = SharedAppGroup.hostsRequiringReauthentication(in: defaults).contains(host.id)
    }

    func consumeWebSessionBootstrap() {
        webSessionBootstrap = nil
    }

    func syncReauthenticationFlag() {
        guard !isRemoved, !isDisconnecting else { return }
        if SharedAppGroup.hostsRequiringReauthentication(in: defaults).contains(host.id) {
            needsReauthentication = true
        }
    }

    func registerPushIfPossible(apnsToken: String, environment: String) async {
        guard !isDisconnecting, !isRemoved, !isRegisteringPush else { return }
        isRegisteringPush = true
        pushRegistrationError = nil
        defer { isRegisteringPush = false }

        do {
            let registrationID = try await withAuthorizedAccess { accessToken, configuration in
                try await self.authentication.registerPush(
                    apnsToken: apnsToken,
                    environment: environment,
                    accessToken: accessToken,
                    configuration: configuration
                )
            }
            guard !isRemoved, !isDisconnecting else { return }
            // Hold the cross-process refresh lock while updating push metadata so a
            // concurrent extension token rotation cannot be overwritten with a stale token.
            try await CredentialRefreshLock.withLock(for: host.id) {
                guard !isRemoved, !isDisconnecting else { return }
                if let currentCredential = try await credentials.loadAsync(host.id) {
                    try await credentials.save(
                        currentCredential.updatingPushRegistration(
                            apnsToken: apnsToken,
                            apnsEnvironment: environment,
                            registrationID: registrationID
                        ),
                        host.id
                    )
                }
            }
            guard !isRemoved, !isDisconnecting else { return }
            pushRegistered = true
            self.registrationID = registrationID
        } catch {
            pushRegistrationError = error.localizedDescription
        }
    }

    func sendTestPush(apnsToken: String? = nil, environment: String? = nil) async {
        guard !isDisconnecting, !isRemoved, pushRegistered, !isUpdatingPush else { return }
        isUpdatingPush = true
        pushRegistrationError = nil
        defer { isUpdatingPush = false }

        do {
            try await withAuthorizedAccess { accessToken, configuration in
                try await self.authentication.sendTestPush(
                    accessToken: accessToken,
                    configuration: configuration
                )
            }
        } catch MobileAuthenticationError.missingPushRegistration {
            let saved = try? await credentials.loadAsync(host.id)
            let tokenToRegister = apnsToken ?? saved?.apnsToken
            let envToRegister = environment ?? saved?.apnsEnvironment
            guard let tokenToRegister, let envToRegister else {
                pushRegistered = false
                pushRegistrationError = MobileAuthenticationError.missingPushRegistration.localizedDescription
                return
            }
            await registerPushIfPossible(apnsToken: tokenToRegister, environment: envToRegister)
            guard pushRegistered, pushRegistrationError == nil, !isRemoved, !isDisconnecting else { return }
            do {
                try await withAuthorizedAccess { accessToken, configuration in
                    try await self.authentication.sendTestPush(
                        accessToken: accessToken,
                        configuration: configuration
                    )
                }
            } catch {
                pushRegistrationError = error.localizedDescription
            }
        } catch {
            pushRegistrationError = error.localizedDescription
        }
    }

    func verifyHealthIfNeeded(apnsToken: String?, environment: String, force: Bool = false) async {
        syncReauthenticationFlag()
        guard !isDisconnecting, !isRemoved, !isReconnecting, !needsReauthentication else { return }
        if !force, let last = lastHealthCheckAt, Date().timeIntervalSince(last) < Self.healthCheckInterval {
            return
        }

        do {
            let registered = try await withAuthorizedAccess { accessToken, configuration in
                try await self.authentication.pushRegistrationStatus(
                    accessToken: accessToken,
                    configuration: configuration
                )
            }
            guard !isRemoved, !isDisconnecting else { return }
            lastHealthCheckAt = Date()
            if registered {
                pushRegistered = true
            } else {
                pushRegistered = false
                let savedToken = (try? await credentials.loadAsync(host.id))?.apnsToken
                if let token = apnsToken ?? savedToken {
                    await registerPushIfPossible(apnsToken: token, environment: environment)
                }
            }
        } catch let error as MobileAuthenticationError where error.isReauthenticationRequired {
            pushRegistrationError = error.localizedDescription
        } catch {
            // Ignore transient offline/server errors during background health checks.
        }
    }

    func loadActivity(reset: Bool = true) async {
        guard !isDisconnecting, !isRemoved, !isLoadingActivity else { return }
        guard reset || nextActivityBeforeID != nil else { return }
        isLoadingActivity = true
        activityError = nil
        defer { isLoadingActivity = false }

        do {
            let beforeID = reset ? nil : nextActivityBeforeID
            let page = try await withAuthorizedAccess { accessToken, configuration in
                try await self.authentication.activity(
                    accessToken: accessToken,
                    configuration: configuration,
                    beforeID: beforeID
                )
            }
            guard !isRemoved else { return }
            if reset {
                activity = page.activity
            } else {
                let existingIDs = Set(activity.map(\.id))
                activity.append(contentsOf: page.activity.filter { !existingIDs.contains($0.id) })
            }
            nextActivityBeforeID = page.nextBeforeID
        } catch {
            activityError = error.localizedDescription
        }
    }

    var canLoadMoreActivity: Bool { nextActivityBeforeID != nil }

    func clearActivityError() {
        activityError = nil
    }

    func openActivity(_ item: ActivityItem) {
        guard !isRemoved, let destination = item.destination(on: host) else {
            activityError = "This activity item has an invalid destination."
            return
        }
        webDestination = destination
        guard !item.viewed else { return }
        if let index = activity.firstIndex(where: { $0.id == item.id }) {
            activity[index].viewed = true
        }
        Task { await markActivityViewed(item.id, host: host) }
    }

    func consumeWebDestination() {
        webDestination = nil
    }

    func openNotifications(destinationPath: String? = nil) {
        guard !isRemoved else { return }
        if let destinationPath,
           destinationPath.hasPrefix("/"),
           !destinationPath.hasPrefix("//"),
           let destination = URL(string: destinationPath, relativeTo: host.origin)?.absoluteURL,
           destination.matchesOrigin(host.origin) {
            webDestination = destination
            return
        }
        webDestination = host.origin.appendingPathComponent("notifications")
    }

    private func markActivityViewed(_ id: Int, host: ConnectedHost) async {
        do {
            try await withAuthorizedAccess { accessToken, configuration in
                try await self.authentication.markActivityViewed(
                    id: id,
                    accessToken: accessToken,
                    configuration: configuration
                )
            }
        } catch {
            if let index = activity.firstIndex(where: { $0.id == id }) {
                activity[index].viewed = false
            }
            activityError = error.localizedDescription
        }
    }

    private func withAuthorizedAccess<T>(
        _ operation: @escaping (String, MobileHostConfiguration) async throws -> T
    ) async throws -> T {
        do {
            let (configuration, accessToken) = try await validAccess(forceRefresh: false)
            guard !isRemoved, !isDisconnecting else { throw CancellationError() }
            return try await operation(accessToken, configuration)
        } catch MobileAuthenticationError.tokenExpired {
            let (configuration, accessToken) = try await validAccess(forceRefresh: true)
            guard !isRemoved, !isDisconnecting else { throw CancellationError() }
            do {
                return try await operation(accessToken, configuration)
            } catch let error as MobileAuthenticationError where error.isReauthenticationRequired {
                markNeedsReauthentication(message: error.localizedDescription)
                throw error
            }
        } catch let error as MobileAuthenticationError where error.isReauthenticationRequired {
            markNeedsReauthentication(message: error.localizedDescription)
            throw error
        }
    }

    private func validAccess(forceRefresh: Bool) async throws -> (MobileHostConfiguration, String) {
        guard !isRemoved, !isDisconnecting else { throw CancellationError() }
        if !forceRefresh, let accessRefreshTask {
            return try await accessRefreshTask.value
        }
        if forceRefresh, let existingTask = accessRefreshTask {
            _ = try? await existingTask.value
        }
        let task = Task { @MainActor in
            try await CredentialRefreshLock.withLock(for: host.id) {
                guard !isRemoved, !isDisconnecting else { throw CancellationError() }
                guard let credential = try await credentials.loadAsync(host.id) else {
                    let error = MobileAuthenticationError.reauthenticationRequired(
                        "Sign in again to reconnect \(host.displayName)."
                    )
                    markNeedsReauthentication(message: error.localizedDescription)
                    throw error
                }
                let configuration = try await resolvedConfiguration()
                if !forceRefresh, let cachedAccessToken = credential.validAccessToken() {
                    clearNeedsReauthentication()
                    return (configuration, cachedAccessToken)
                }
                let token: MobileTokenResponse
                do {
                    token = try await authentication.refresh(host: host, credential: credential)
                } catch let error as MobileAuthenticationError where error.isReauthenticationRequired {
                    markNeedsReauthentication(message: error.localizedDescription)
                    throw error
                }
                guard !isRemoved else { throw CancellationError() }
                guard let currentCredential = try await credentials.loadAsync(host.id) else { throw CancellationError() }
                guard !isRemoved else { throw CancellationError() }
                try await credentials.save(
                    currentCredential.updatingTokens(
                        deviceID: token.device.id,
                        accessToken: token.accessToken,
                        expiresIn: token.expiresIn,
                        refreshToken: token.refreshToken
                    ),
                    host.id
                )
                clearNeedsReauthentication()
                return (configuration, token.accessToken)
            }
        }
        accessRefreshTask = task
        defer { accessRefreshTask = nil }
        return try await task.value
    }

    private func resolvedConfiguration() async throws -> MobileHostConfiguration {
        if let cachedConfiguration,
           let fetchedAt = cachedConfigurationFetchedAt,
           Date().timeIntervalSince(fetchedAt) < Self.configurationCacheTTL {
            return cachedConfiguration
        }
        let fresh = try await authentication.configuration(for: host)
        cachedConfiguration = fresh
        cachedConfigurationFetchedAt = Date()
        return fresh
    }

    private func markNeedsReauthentication(message: String) {
        needsReauthentication = true
        pushRegistrationError = message
        SharedAppGroup.markHostNeedsReauthentication(host.id, in: defaults)
    }

    private func clearNeedsReauthentication() {
        needsReauthentication = false
        SharedAppGroup.clearHostNeedsReauthentication(host.id, in: defaults)
    }

    func reconnect(apnsToken: String?, environment: String) async {
        guard !isDisconnecting, !isRemoved, !isReconnecting else { return }
        isReconnecting = true
        pushRegistrationError = nil
        defer { isReconnecting = false }

        do {
            let proposal = ConnectionProposal(configURL: host.origin.appending(path: "api/v1/mobile/config"))
            let result = try await authentication.connect(using: proposal)
            guard !isRemoved, !isDisconnecting else { return }
            try await CredentialRefreshLock.withLock(for: host.id) {
                guard !isRemoved, !isDisconnecting else { return }
                try await credentials.save(
                    StoredDeviceCredential(
                        deviceID: result.token.device.id,
                        refreshToken: result.token.refreshToken,
                        accessToken: result.token.accessToken,
                        accessTokenExpiresAt: Date().addingTimeInterval(TimeInterval(max(result.token.expiresIn, 0)))
                    ),
                    host.id
                )
            }
            cachedConfiguration = result.configuration
            cachedConfigurationFetchedAt = Date()
            lastHealthCheckAt = nil
            pushRegistered = false
            registrationID = nil
            activityError = nil
            clearNeedsReauthentication()
            webSessionBootstrap = result.bootstrap
            if let apnsToken {
                await registerPushIfPossible(apnsToken: apnsToken, environment: environment)
            }
        } catch MobileAuthenticationError.authenticationCancelled {
            // Keep needsReauthentication active without overwriting with a cancellation error.
        } catch {
            pushRegistrationError = error.localizedDescription
        }
    }

    func disconnect() async {
        guard !isDisconnecting, !isRemoved else { return }
        isDisconnecting = true
        // Finish an in-flight rotation before revoking with the newest credential.
        _ = try? await accessRefreshTask?.value
        isRemoved = true
        if let credential = try? await credentials.loadAsync(host.id) {
            try? await authentication.disconnect(host: host, credential: credential)
        }
        await credentials.delete(host.id)
        SharedAppGroup.clearHostNeedsReauthentication(host.id, in: defaults)
        await clearHostData(host, registrationID)
        webSessionBootstrap = nil
        webDestination = nil
        activity = []
        pushRegistered = false
        registrationID = nil
        needsReauthentication = false
        isDisconnecting = false
    }
}

struct ServerActivityItem: Identifiable {
    struct ID: Hashable { let hostID: UUID; let activityID: Int }
    let connection: HostConnection
    let activity: ActivityItem
    var id: ID { ID(hostID: connection.id, activityID: activity.id) }
}

/// Keeps server membership separate from the server currently shown on screen.
@MainActor
final class ConnectionStore: ObservableObject {
    @Published private(set) var connections: [HostConnection] = []
    @Published private(set) var selectedHostID: UUID?
    @Published var connectionProposal: ConnectionProposal?
    @Published var connectionError: String?
    @Published private(set) var isConnecting = false
    @Published var activityPresented = false
    @Published var addHostPresented = false

    var selectedConnection: HostConnection? { connections.first { $0.id == selectedHostID } }
    var connectedHost: ConnectedHost? { selectedConnection?.host }
    var combinedActivity: [ServerActivityItem] {
        connections.flatMap { connection in
            connection.activity.map { ServerActivityItem(connection: connection, activity: $0) }
        }.sorted {
            if $0.activity.createdAt != $1.activity.createdAt { return $0.activity.createdAt > $1.activity.createdAt }
            if $0.connection.id != $1.connection.id { return $0.connection.id.uuidString < $1.connection.id.uuidString }
            return $0.activity.id > $1.activity.id
        }
    }

    private let defaults: UserDefaults
    private let authentication: any MobileAuthenticationProviding
    private let credentials: DeviceCredentialAccess
    private let clearHostData: (ConnectedHost, UUID?) async -> Void
    private var subscriptions: [UUID: AnyCancellable] = [:]
    private struct SavedConnections: Codable {
        let hosts: [ConnectedHost]
        let selectedHostID: UUID?
    }

    init(defaults: UserDefaults = SharedAppGroup.sharedDefaults(),
         authentication: any MobileAuthenticationProviding = MobileAuthenticationService.shared,
         credentials: DeviceCredentialAccess = .keychain,
         clearHostData: @escaping (ConnectedHost, UUID?) async -> Void = { await HostDataCleaner.clearData(for: $0, registrationID: $1) }) {
        self.defaults = defaults
        self.authentication = authentication
        self.credentials = credentials
        self.clearHostData = clearHostData
        var savedData = defaults.data(forKey: "connectedServers")
#if DEBUG
        // UI fixtures contain only server metadata, never credentials or tokens.
        let arguments = ProcessInfo.processInfo.arguments
        if let index = arguments.firstIndex(of: "-connectedServers"), arguments.indices.contains(index + 1) {
            savedData = arguments[index + 1].data(using: .utf8)
        }
#endif
        if let data = savedData,
           let saved = try? JSONDecoder().decode(SavedConnections.self, from: data) {
            for host in saved.hosts where !connections.contains(where: { $0.id == host.id || $0.host.origin.matchesOrigin(host.origin) }) {
                appendConnection(host: host)
            }
            selectedHostID = connections.first { $0.id == saved.selectedHostID }?.id ?? connections.first?.id
        } else if let data = defaults.data(forKey: "connectedHost"),
                  let host = try? JSONDecoder().decode(ConnectedHost.self, from: data) {
            // Preserve the old UUID/Keychain item and its existing default WebKit profile.
            appendConnection(host: host)
            selectedHostID = host.id
            persist()
            defaults.removeObject(forKey: "connectedHost")
            defaults.removeObject(forKey: "pushRegistered")
        }
        CrashReporting.setActiveHost(selectedConnection?.host)
    }

    func select(_ connection: HostConnection) {
        guard connections.contains(where: { $0 === connection }) else { return }
        selectedHostID = connection.id
        CrashReporting.setActiveHost(connection.host)
        persist()
    }

    func proposeConnection(to input: String) throws {
        connectionError = nil
        propose(try ConnectionLinkParser.proposal(forHostInput: input))
    }

    func handleIncomingURL(_ url: URL) {
        do {
            connectionError = nil
            propose(try ConnectionLinkParser.parse(url))
        } catch { connectionError = error.localizedDescription }
    }

    private func propose(_ proposal: ConnectionProposal) {
        guard !isConnecting else { return }
        if let existing = connections.first(where: { $0.host.origin.matchesOrigin(proposal.origin) }) {
            select(existing)
            connectionProposal = nil
            addHostPresented = false
        } else {
            connectionProposal = proposal
        }
    }

    func cancelConnectionProposal() {
        guard !isConnecting else { return }
        connectionProposal = nil
        connectionError = nil
    }

    func confirmConnection() async {
        guard let proposal = connectionProposal else { return }
        await performConnection(using: proposal)
    }

    func connectDirectly(to input: String) async {
        guard !isConnecting else { return }
        do {
            connectionError = nil
            let proposal = try ConnectionLinkParser.proposal(forHostInput: input)
            if let existing = connections.first(where: { $0.host.origin.matchesOrigin(proposal.origin) }) {
                select(existing)
                connectionProposal = nil
                addHostPresented = false
                return
            }
            await performConnection(using: proposal)
        } catch {
            connectionError = (error as? LocalizedError)?.errorDescription ?? error.localizedDescription
        }
    }

    private func performConnection(using proposal: ConnectionProposal) async {
        guard !isConnecting else { return }
        isConnecting = true
        connectionError = nil
        defer { isConnecting = false }
        do {
            let result = try await authentication.connect(using: proposal)
            try await credentials.save(
                StoredDeviceCredential(
                    deviceID: result.token.device.id,
                    refreshToken: result.token.refreshToken,
                    accessToken: result.token.accessToken,
                    accessTokenExpiresAt: Date().addingTimeInterval(TimeInterval(max(result.token.expiresIn, 0)))
                ),
                result.host.id
            )
            SharedAppGroup.clearHostNeedsReauthentication(result.host.id, in: defaults)
            appendConnection(host: result.host, bootstrap: result.bootstrap)
            selectedHostID = result.host.id
            CrashReporting.setActiveHost(result.host)
            persist()
            connectionProposal = nil
            addHostPresented = false
        } catch { connectionError = error.localizedDescription }
    }

    func reconnect(_ connection: HostConnection, apnsToken: String?, environment: String) async {
        guard connections.contains(where: { $0 === connection }) else { return }
        await connection.reconnect(apnsToken: apnsToken, environment: environment)
    }

    func verifyHealthOnForeground(apnsToken: String?, environment: String, force: Bool = false) async {
        await withTaskGroup(of: Void.self) { group in
            for connection in connections {
                group.addTask {
                    await connection.verifyHealthIfNeeded(
                        apnsToken: apnsToken,
                        environment: environment,
                        force: force
                    )
                }
            }
        }
    }

    func registerPushIfPossible(apnsToken: String, environment: String) async {
        // One unavailable server must not prevent registration on the others.
        await withTaskGroup(of: Void.self) { group in
            for connection in connections {
                group.addTask { await connection.registerPushIfPossible(apnsToken: apnsToken, environment: environment) }
            }
        }
    }

    func loadActivity(reset: Bool = true) async {
        await withTaskGroup(of: Void.self) { group in
            for connection in connections {
                group.addTask { await connection.loadActivity(reset: reset) }
            }
        }
    }

    func openActivity(_ item: ServerActivityItem) {
        guard connections.contains(where: { $0 === item.connection }) else { return }
        select(item.connection)
        item.connection.openActivity(item.activity)
        activityPresented = false
    }

    func openNotification(registrationID: UUID?, destinationPath: String? = nil) {
        // Unknown/old/disconnected registrations can only open the combined activity view.
        guard let registrationID,
              let connection = connections.first(where: { $0.registrationID == registrationID }) else {
            activityPresented = true
            return
        }
        select(connection)
        connection.openNotifications(destinationPath: destinationPath)
        activityPresented = false
    }

    func disconnect(_ connection: HostConnection) async {
        guard connections.contains(where: { $0 === connection }), !connection.isDisconnecting else { return }
        // Remove the page before clearing its website data so it cannot refill the store.
        connections.removeAll { $0 === connection }
        subscriptions.removeValue(forKey: connection.id)
        if selectedHostID == connection.id { selectedHostID = connections.first?.id }
        CrashReporting.setActiveHost(selectedConnection?.host)
        persist()
        await connection.disconnect()
    }

    private func appendConnection(host: ConnectedHost, bootstrap: WebSessionBootstrap? = nil) {
        let connection = HostConnection(host: host, authentication: authentication, credentials: credentials,
                                        defaults: defaults, clearHostData: clearHostData, bootstrap: bootstrap)
        subscriptions[host.id] = connection.objectWillChange.sink { [weak self] _ in self?.objectWillChange.send() }
        connections.append(connection)
    }

    private func persist() {
        let saved = SavedConnections(hosts: connections.map(\.host), selectedHostID: selectedHostID)
        defaults.set(try? JSONEncoder().encode(saved), forKey: "connectedServers")
    }
}
