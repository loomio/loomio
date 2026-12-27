import Foundation
import XCTest
@testable import Loomio_Mobile

final class NotificationContentResolverTests: XCTestCase {
    func testEnrichesNotificationWithBodyAndDestinationForSingleHost() async throws {
        let host = try ConnectedHost(input: "https://www.loomio.com")
        let registrationID = UUID()
        let deviceID = UUID()
        let credentialBox = CredentialBox([
            host.id: StoredDeviceCredential(
                deviceID: deviceID,
                refreshToken: "initial-refresh",
                apnsToken: "apns-token-1",
                apnsEnvironment: "production",
                registrationID: registrationID
            )
        ])
        let transport = StubNotificationTransport(
            deviceID: deviceID,
            items: [
                ActivityItem(
                    id: 42,
                    kind: "new_comment",
                    title: "Q3 Budget",
                    body: "Rob commented on Q3 Budget",
                    name: nil,
                    actorName: "Rob",
                    url: "/d/q3-budget/42",
                    createdAt: Date(timeIntervalSince1970: 1_700_000_000),
                    viewed: false
                )
            ]
        )
        let lockDir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: lockDir) }

        let resolver = NotificationContentResolver(
            loadHosts: { [host] },
            loadCredential: { credentialBox.load($0) },
            saveCredential: { credentialBox.save($0, for: $1) },
            transport: transport,
            lockDirectory: lockDir
        )

        let resolved = await resolver.resolve(registrationIDString: registrationID.uuidString)
        XCTAssertEqual(
            resolved,
            ResolvedNotificationContent(
                title: "Q3 Budget",
                subtitle: "",
                body: "Rob commented on Q3 Budget",
                destinationPath: "/d/q3-budget/42"
            )
        )
        let rotated = credentialBox.load(host.id)
        XCTAssertEqual(rotated?.refreshToken, "rotated-refresh")
        XCTAssertEqual(rotated?.accessToken, "fresh-access")
        XCTAssertNotNil(rotated?.accessTokenExpiresAt)
        XCTAssertEqual(rotated?.apnsToken, "apns-token-1")
        XCTAssertEqual(rotated?.registrationID, registrationID)
    }

    func testReusesCachedAccessTokenWithoutRotatingRefreshToken() async throws {
        let host = try ConnectedHost(input: "https://www.loomio.com")
        let registrationID = UUID()
        let deviceID = UUID()
        let now = Date(timeIntervalSince1970: 1_700_000_000)
        let credentialBox = CredentialBox([
            host.id: StoredDeviceCredential(
                deviceID: deviceID,
                refreshToken: "initial-refresh",
                accessToken: "cached-access",
                accessTokenExpiresAt: now.addingTimeInterval(600),
                apnsToken: "apns-token-1",
                apnsEnvironment: "production",
                registrationID: registrationID
            )
        ])
        let transport = CountingNotificationTransport(
            deviceID: deviceID,
            items: [
                ActivityItem(
                    id: 99,
                    kind: "new_comment",
                    title: "Cached Test",
                    body: "Rob commented",
                    name: nil,
                    actorName: "Rob",
                    url: "/d/cached/99",
                    createdAt: now,
                    viewed: false
                )
            ]
        )
        let lockDir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: lockDir) }

        let resolver = NotificationContentResolver(
            loadHosts: { [host] },
            loadCredential: { credentialBox.load($0) },
            saveCredential: { credentialBox.save($0, for: $1) },
            markNeedsReauthentication: { _ in XCTFail("Should not mark reauth on success") },
            clearNeedsReauthentication: { _ in },
            transport: transport,
            lockDirectory: lockDir,
            now: { now }
        )

        let resolved = await resolver.resolve(registrationIDString: registrationID.uuidString)
        XCTAssertEqual(resolved?.title, "Cached Test")
        XCTAssertEqual(transport.refreshCount, 0)
        XCTAssertEqual(credentialBox.load(host.id)?.refreshToken, "initial-refresh")
    }

    func testMarksHostForReauthenticationWhenExtensionRefreshReturnsInvalidGrant() async throws {
        let host = try ConnectedHost(input: "https://www.loomio.com")
        let registrationID = UUID()
        let deviceID = UUID()
        let credentialBox = CredentialBox([
            host.id: StoredDeviceCredential(
                deviceID: deviceID,
                refreshToken: "stale-refresh",
                apnsToken: "apns-token-1",
                apnsEnvironment: "production",
                registrationID: registrationID
            )
        ])
        let transport = CountingNotificationTransport(
            deviceID: deviceID,
            items: [],
            refreshError: MobileAuthenticationError.reauthenticationRequired("The authorization could not be completed.")
        )
        let lockDir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: lockDir) }
        let markedBox = MarkedHostBox()

        let resolver = NotificationContentResolver(
            loadHosts: { [host] },
            loadCredential: { credentialBox.load($0) },
            saveCredential: { credentialBox.save($0, for: $1) },
            markNeedsReauthentication: { markedBox.mark($0) },
            clearNeedsReauthentication: { _ in },
            transport: transport,
            lockDirectory: lockDir
        )

        let resolved = await resolver.resolve(registrationIDString: registrationID.uuidString)
        XCTAssertNil(resolved)
        XCTAssertEqual(markedBox.markedIDs, [host.id])
    }

    func testIncludesHostSubtitleWhenMultipleServersConnectedAndFallsBackWithoutBody() async throws {
        let first = try ConnectedHost(input: "https://www.loomio.com")
        let second = try ConnectedHost(input: "https://loomio.nz")
        let registrationID = UUID()
        let deviceID = UUID()
        let credentialBox = CredentialBox([
            second.id: StoredDeviceCredential(
                deviceID: deviceID,
                refreshToken: "initial-refresh",
                apnsToken: "apns-token-2",
                apnsEnvironment: "production",
                registrationID: registrationID
            )
        ])
        let transport = StubNotificationTransport(
            deviceID: deviceID,
            items: [
                ActivityItem(
                    id: 9,
                    kind: "proposal_started",
                    title: "Adopt 4-day week",
                    body: nil,
                    name: nil,
                    actorName: "Aroha",
                    url: "/p/abc123",
                    createdAt: Date(timeIntervalSince1970: 1_700_000_000),
                    viewed: false
                )
            ]
        )
        let lockDir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: lockDir) }

        let resolver = NotificationContentResolver(
            loadHosts: { [first, second] },
            loadCredential: { credentialBox.load($0) },
            saveCredential: { credentialBox.save($0, for: $1) },
            transport: transport,
            lockDirectory: lockDir
        )

        let resolved = await resolver.resolve(registrationIDString: registrationID.uuidString)
        XCTAssertEqual(resolved?.title, "Adopt 4-day week")
        XCTAssertEqual(resolved?.subtitle, "loomio.nz")
        XCTAssertEqual(resolved?.body, "Aroha — Adopt 4-day week")
        XCTAssertEqual(resolved?.destinationPath, "/p/abc123")
    }

    func testUnknownRegistrationReturnsNil() async throws {
        let host = try ConnectedHost(input: "https://www.loomio.com")
        let resolver = NotificationContentResolver(
            loadHosts: { [host] },
            loadCredential: { _ in nil },
            saveCredential: { _, _ in },
            transport: StubNotificationTransport(deviceID: UUID(), items: [])
        )
        let resolved = await resolver.resolve(registrationIDString: UUID().uuidString)
        XCTAssertNil(resolved)
    }

    func testSharedAppGroupMigratesStandardDefaultsToSharedSuite() throws {
        let standardSuite = "Standard-\(UUID())"
        let sharedSuite = "Shared-\(UUID())"
        let standard = UserDefaults(suiteName: standardSuite)!
        let shared = UserDefaults(suiteName: sharedSuite)!
        defer {
            standard.removePersistentDomain(forName: standardSuite)
            shared.removePersistentDomain(forName: sharedSuite)
        }

        let host = try ConnectedHost(input: "https://www.loomio.com")
        let encoded = try JSONEncoder().encode(SharedAppGroup.SavedConnections(hosts: [host], selectedHostID: host.id))
        standard.set(encoded, forKey: SharedAppGroup.connectedServersKey)

        SharedAppGroup.migrateIfNeeded(from: standard, to: shared)
        XCTAssertEqual(SharedAppGroup.loadSavedHosts(from: shared), [host])
    }

    @MainActor
    func testOpenNotificationDeepLinksValidPathAndRejectsCrossOriginPath() async throws {
        let suite = "NotificationDeepLink-\(UUID())"
        let defaults = UserDefaults(suiteName: suite)!
        defer { defaults.removePersistentDomain(forName: suite) }

        let host = try ConnectedHost(input: "https://www.loomio.com")
        let encoded = try JSONEncoder().encode(SharedAppGroup.SavedConnections(hosts: [host], selectedHostID: host.id))
        defaults.set(encoded, forKey: SharedAppGroup.connectedServersKey)

        let registrationID = UUID()
        let credential = StoredDeviceCredential(
            deviceID: UUID(),
            refreshToken: "refresh",
            apnsToken: "apns",
            apnsEnvironment: "sandbox",
            registrationID: registrationID
        )
        let store = ConnectionStore(
            defaults: defaults,
            credentials: DeviceCredentialAccess(
                load: { $0 == host.id ? credential : nil },
                save: { _, _ in },
                delete: { _ in }
            ),
            clearHostData: { _, _ in }
        )

        store.openNotification(registrationID: registrationID, destinationPath: "/d/thread-1/5")
        XCTAssertEqual(store.selectedConnection?.webDestination, URL(string: "https://www.loomio.com/d/thread-1/5"))

        store.openNotification(registrationID: registrationID, destinationPath: "//evil.example/phish")
        XCTAssertEqual(store.selectedConnection?.webDestination, URL(string: "https://www.loomio.com/notifications"))
    }
}

private final class CredentialBox: @unchecked Sendable {
    private let lock = NSLock()
    private var values: [UUID: StoredDeviceCredential]

    init(_ values: [UUID: StoredDeviceCredential]) {
        self.values = values
    }

    func load(_ id: UUID) -> StoredDeviceCredential? {
        lock.lock()
        defer { lock.unlock() }
        return values[id]
    }

    func save(_ credential: StoredDeviceCredential, for id: UUID) {
        lock.lock()
        defer { lock.unlock() }
        values[id] = credential
    }
}

private struct StubNotificationTransport: NotificationActivityTransport {
    let deviceID: UUID
    let items: [ActivityItem]

    func configuration(for host: ConnectedHost) async throws -> MobileHostConfiguration {
        let origin = host.origin
        return MobileHostConfiguration(
            protocolVersion: 1,
            issuer: origin,
            authorizationEndpoint: origin.appending(path: "mobile/authorize"),
            tokenEndpoint: origin.appending(path: "api/v1/mobile/token"),
            webSessionTicketEndpoint: origin.appending(path: "api/v1/mobile/web-session-tickets"),
            webSessionBootstrapEndpoint: origin.appending(path: "mobile/web-session"),
            relayAuthorizationEndpoint: origin.appending(path: "api/v1/mobile/relay-authorizations"),
            pushRegistrationEndpoint: origin.appending(path: "api/v1/mobile/push-registration"),
            activityEndpoint: origin.appending(path: "api/v1/mobile/activity"),
            deviceEndpoint: origin.appending(path: "api/v1/mobile/device")
        )
    }

    func refresh(host: ConnectedHost, credential: StoredDeviceCredential) async throws -> MobileTokenResponse {
        MobileTokenResponse(
            tokenType: "Bearer",
            accessToken: "fresh-access",
            expiresIn: 600,
            refreshToken: "rotated-refresh",
            refreshTokenExpiresIn: 86_400,
            device: MobileTokenResponse.Device(id: deviceID, name: "Test phone"),
            scope: "activity:read"
        )
    }

    func latestActivity(accessToken: String, configuration: MobileHostConfiguration) async throws -> [ActivityItem] {
        items
    }
}

private final class MarkedHostBox: @unchecked Sendable {
    private let lock = NSLock()
    private var ids: [UUID] = []

    func mark(_ id: UUID) {
        lock.lock()
        ids.append(id)
        lock.unlock()
    }

    var markedIDs: [UUID] {
        lock.lock()
        defer { lock.unlock() }
        return ids
    }
}

private final class CountingNotificationTransport: NotificationActivityTransport, @unchecked Sendable {
    private let lock = NSLock()
    private let deviceID: UUID
    private let items: [ActivityItem]
    private let refreshError: Error?
    private var _refreshCount = 0

    init(deviceID: UUID, items: [ActivityItem], refreshError: Error? = nil) {
        self.deviceID = deviceID
        self.items = items
        self.refreshError = refreshError
    }

    var refreshCount: Int {
        lock.lock()
        defer { lock.unlock() }
        return _refreshCount
    }

    func configuration(for host: ConnectedHost) async throws -> MobileHostConfiguration {
        try await StubNotificationTransport(deviceID: deviceID, items: items).configuration(for: host)
    }

    func refresh(host: ConnectedHost, credential: StoredDeviceCredential) async throws -> MobileTokenResponse {
        incrementRefreshCount()
        if let refreshError { throw refreshError }
        return try await StubNotificationTransport(deviceID: deviceID, items: items).refresh(host: host, credential: credential)
    }

    private func incrementRefreshCount() {
        lock.lock()
        _refreshCount += 1
        lock.unlock()
    }

    func latestActivity(accessToken: String, configuration: MobileHostConfiguration) async throws -> [ActivityItem] {
        items
    }
}
