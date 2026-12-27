import Darwin
import Foundation

enum SharedAppGroup {
    static let suiteName = "group.org.loomio.mobile"
    static let keychainAccessGroupSuffix = "org.loomio.mobile.shared"
    static let connectedServersKey = "connectedServers"
    static let legacyConnectedHostKey = "connectedHost"
    static let reauthRequiredHostIDsKey = "hostsRequiringReauthentication"

    struct SavedConnections: Codable, Equatable, Sendable {
        let hosts: [ConnectedHost]
        let selectedHostID: UUID?
    }

    static func sharedDefaults(standard: UserDefaults = .standard) -> UserDefaults {
        guard let shared = UserDefaults(suiteName: suiteName) else { return standard }
        migrateIfNeeded(from: standard, to: shared)
        return shared
    }

    static func migrateIfNeeded(from standard: UserDefaults, to shared: UserDefaults) {
        guard shared.data(forKey: connectedServersKey) == nil else { return }
        if let saved = standard.data(forKey: connectedServersKey) {
            shared.set(saved, forKey: connectedServersKey)
        } else if let legacy = standard.data(forKey: legacyConnectedHostKey),
                  shared.data(forKey: legacyConnectedHostKey) == nil {
            shared.set(legacy, forKey: legacyConnectedHostKey)
        }
    }

    static func loadSavedHosts(from defaults: UserDefaults = sharedDefaults()) -> [ConnectedHost] {
        guard let data = defaults.data(forKey: connectedServersKey),
              let saved = try? JSONDecoder().decode(SavedConnections.self, from: data) else {
            return []
        }
        return saved.hosts
    }

    static func hostsRequiringReauthentication(in defaults: UserDefaults = sharedDefaults()) -> Set<UUID> {
        let raw = defaults.stringArray(forKey: reauthRequiredHostIDsKey) ?? []
        return Set(raw.compactMap(UUID.init(uuidString:)))
    }

    static func markHostNeedsReauthentication(_ hostID: UUID, in defaults: UserDefaults = sharedDefaults()) {
        var ids = hostsRequiringReauthentication(in: defaults)
        guard ids.insert(hostID).inserted else { return }
        defaults.set(ids.map(\.uuidString).sorted(), forKey: reauthRequiredHostIDsKey)
    }

    static func clearHostNeedsReauthentication(_ hostID: UUID, in defaults: UserDefaults = sharedDefaults()) {
        var ids = hostsRequiringReauthentication(in: defaults)
        guard ids.remove(hostID) != nil else { return }
        defaults.set(ids.map(\.uuidString).sorted(), forKey: reauthRequiredHostIDsKey)
    }

    static func keychainAccessGroup(bundle: Bundle = .main) -> String? {
        guard let prefix = bundle.object(forInfoDictionaryKey: "AppIdentifierPrefix") as? String,
              !prefix.isEmpty,
              !prefix.contains("$(") else {
            return nil
        }
        return "\(prefix)\(keychainAccessGroupSuffix)"
    }
}

enum CredentialRefreshLock {
    static func withLock<T>(
        for hostID: UUID,
        directory: URL? = nil,
        isolation: isolated (any Actor)? = #isolation,
        operation: () async throws -> T
    ) async throws -> T {
        let baseDirectory = directory
            ?? FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: SharedAppGroup.suiteName)
            ?? FileManager.default.temporaryDirectory
        let lockDir = baseDirectory.appendingPathComponent("locks", isDirectory: true)
        try FileManager.default.createDirectory(at: lockDir, withIntermediateDirectories: true)
        let lockFile = lockDir.appendingPathComponent("refresh-\(hostID.uuidString).lock")

        let fd: Int32 = try await Task.detached(priority: .userInitiated) {
            let descriptor = open(lockFile.path, O_CREAT | O_RDWR, 0o600)
            guard descriptor >= 0 else {
                throw POSIXError(POSIXErrorCode(rawValue: errno) ?? .EIO)
            }
            while flock(descriptor, LOCK_EX) != 0 {
                if errno == EINTR { continue }
                let err = errno
                close(descriptor)
                throw POSIXError(POSIXErrorCode(rawValue: err) ?? .EIO)
            }
            return descriptor
        }.value

        defer {
            flock(fd, LOCK_UN)
            close(fd)
        }
        return try await operation()
    }
}
