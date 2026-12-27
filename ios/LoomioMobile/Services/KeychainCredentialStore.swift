import Foundation
import Security

struct StoredDeviceCredential: Codable, Equatable, Sendable {
    let deviceID: UUID
    let refreshToken: String
    let accessToken: String?
    let accessTokenExpiresAt: Date?
    let apnsToken: String?
    let apnsEnvironment: String?
    let registrationID: UUID?

    init(
        deviceID: UUID,
        refreshToken: String,
        accessToken: String? = nil,
        accessTokenExpiresAt: Date? = nil,
        apnsToken: String? = nil,
        apnsEnvironment: String? = nil,
        registrationID: UUID? = nil
    ) {
        self.deviceID = deviceID
        self.refreshToken = refreshToken
        self.accessToken = accessToken
        self.accessTokenExpiresAt = accessTokenExpiresAt
        self.apnsToken = apnsToken
        self.apnsEnvironment = apnsEnvironment
        self.registrationID = registrationID
    }

    func validAccessToken(now: Date = Date(), leeway: TimeInterval = 60) -> String? {
        guard let accessToken,
              !accessToken.isEmpty,
              let accessTokenExpiresAt,
              accessTokenExpiresAt.timeIntervalSince(now) > leeway else {
            return nil
        }
        return accessToken
    }

    func updatingTokens(
        deviceID: UUID,
        accessToken: String,
        expiresIn: Int,
        refreshToken: String,
        now: Date = Date()
    ) -> StoredDeviceCredential {
        StoredDeviceCredential(
            deviceID: deviceID,
            refreshToken: refreshToken,
            accessToken: accessToken,
            accessTokenExpiresAt: now.addingTimeInterval(TimeInterval(max(expiresIn, 0))),
            apnsToken: apnsToken,
            apnsEnvironment: apnsEnvironment,
            registrationID: registrationID
        )
    }

    func clearingAccessToken() -> StoredDeviceCredential {
        StoredDeviceCredential(
            deviceID: deviceID,
            refreshToken: refreshToken,
            accessToken: nil,
            accessTokenExpiresAt: nil,
            apnsToken: apnsToken,
            apnsEnvironment: apnsEnvironment,
            registrationID: registrationID
        )
    }

    func updatingPushRegistration(
        apnsToken: String,
        apnsEnvironment: String,
        registrationID: UUID
    ) -> StoredDeviceCredential {
        StoredDeviceCredential(
            deviceID: deviceID,
            refreshToken: refreshToken,
            accessToken: accessToken,
            accessTokenExpiresAt: accessTokenExpiresAt,
            apnsToken: apnsToken,
            apnsEnvironment: apnsEnvironment,
            registrationID: registrationID
        )
    }
}

enum KeychainCredentialStore {
    private static let service = "org.loomio.mobile.device"

    static func save(_ credential: StoredDeviceCredential, for hostID: UUID) throws {
        let data = try JSONEncoder().encode(credential)
        let sharedGroup = SharedAppGroup.keychainAccessGroup()

        if let sharedGroup {
            do {
                try saveData(data, for: hostID, accessGroup: sharedGroup)
                return
            } catch KeychainError.unhandled(errSecMissingEntitlement) {
                // Fall back to default access group when running without shared keychain entitlements.
            }
        }
        try saveData(data, for: hostID, accessGroup: nil)
    }

    static func load(for hostID: UUID) throws -> StoredDeviceCredential? {
        let sharedGroup = SharedAppGroup.keychainAccessGroup()
        if let sharedGroup {
            do {
                if let credential = try loadItem(for: hostID, accessGroup: sharedGroup) {
                    return credential
                }
            } catch KeychainError.unhandled(errSecMissingEntitlement) {
                return try loadItem(for: hostID, accessGroup: nil)
            }
            // One-time migration for credentials saved before keychain sharing was enabled.
            if let legacy = try loadItem(for: hostID, accessGroup: nil) {
                if let data = try? JSONEncoder().encode(legacy) {
                    try? saveData(data, for: hostID, accessGroup: sharedGroup)
                }
                return legacy
            }
            return nil
        }
        return try loadItem(for: hostID, accessGroup: nil)
    }

    static func delete(for hostID: UUID) {
        // Omitting kSecAttrAccessGroup deletes matching items across all groups accessible to this process.
        deleteItem(for: hostID, accessGroup: nil)
    }

    private static func baseQuery(for hostID: UUID, accessGroup: String?) -> [String: Any] {
        var query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: hostID.uuidString
        ]
        if let accessGroup {
            query[kSecAttrAccessGroup as String] = accessGroup
        }
        return query
    }

    private static func saveData(_ data: Data, for hostID: UUID, accessGroup: String?) throws {
        let query = baseQuery(for: hostID, accessGroup: accessGroup)
        let updates: [String: Any] = [
            kSecValueData as String: data,
            kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
        ]
        let updateStatus = SecItemUpdate(query as CFDictionary, updates as CFDictionary)
        if updateStatus == errSecSuccess { return }
        guard updateStatus == errSecItemNotFound else { throw KeychainError.unhandled(updateStatus) }

        var attributes = query
        updates.forEach { attributes[$0.key] = $0.value }
        let addStatus = SecItemAdd(attributes as CFDictionary, nil)
        guard addStatus == errSecSuccess else { throw KeychainError.unhandled(addStatus) }
    }

    private static func loadItem(for hostID: UUID, accessGroup: String?) throws -> StoredDeviceCredential? {
        var query = baseQuery(for: hostID, accessGroup: accessGroup)
        query[kSecReturnData as String] = true
        query[kSecMatchLimit as String] = kSecMatchLimitOne
        var result: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        if status == errSecItemNotFound { return nil }
        guard status == errSecSuccess, let data = result as? Data else {
            throw KeychainError.unhandled(status)
        }
        return try JSONDecoder().decode(StoredDeviceCredential.self, from: data)
    }

    private static func deleteItem(for hostID: UUID, accessGroup: String?) {
        let query = baseQuery(for: hostID, accessGroup: accessGroup)
        SecItemDelete(query as CFDictionary)
    }
}

enum KeychainError: LocalizedError {
    case unhandled(OSStatus)

    var errorDescription: String? {
        switch self {
        case .unhandled(let status): "Keychain operation failed (\(status))."
        }
    }
}
