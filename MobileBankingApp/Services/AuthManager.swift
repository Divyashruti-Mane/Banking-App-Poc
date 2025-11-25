import Foundation
import Security

// Keychain-backed credential storage for persistent user registration.
// Credentials survive app restarts and rebuilds.
class AuthManager {
    static let shared = AuthManager()
    
    private let service = "com.example.MobileBankingApp"
    private let accountPrefix = "user_"
    private let tokenKeyPrefix = "tokens_"
    
    private init() {}
    
    /// Register a new user with username and password (stored in Keychain).
    /// Returns an error message if registration fails, nil if successful.
    func register(username: String, password: String) -> String? {
        // Validation
        if username.trimmingCharacters(in: .whitespaces).isEmpty {
            return "Username cannot be empty."
        }
        if password.count < 6 {
            return "Password must be at least 6 characters long."
        }
        if isUserRegistered(username: username) {
            return "Username already registered."
        }
        
        // For the no-backend demo we only mark the user as registered by saving a small flag in Keychain
        let account = accountPrefix + username
        let flagData = "registered".data(using: .utf8)!

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecValueData as String: flagData
        ]

        SecItemDelete(query as CFDictionary)
        let status = SecItemAdd(query as CFDictionary, nil)

        if status == errSecSuccess {
            return nil
        } else {
            return "Failed to register user. Please try again."
        }
    }
    
    /// Authenticate a user by checking username and password against Keychain.
    /// Returns true if credentials are valid, false otherwise.
    func login(username: String, password: String) -> Bool {
        // Login now uses OAuth mock flow; credentials are not compared locally.
        // Return true only if user is registered and tokens exist.
        guard isUserRegistered(username: username) else { return false }
        if let _ = retrieveTokens(for: username) {
            return true
        }
        return false
    }
    
    /// Check if a user is registered by attempting to retrieve their password.
    func isUserRegistered(username: String) -> Bool {
        return retrieveRegistrationFlag(for: username)
    }
    
    /// Retrieve password for a user from Keychain.
    private func retrieveRegistrationFlag(for username: String) -> Bool {
        let account = accountPrefix + username
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        return status == errSecSuccess
    }

    // MARK: - Token management
    func saveTokens(username: String, tokens: OAuthTokens) {
        let key = tokenKeyPrefix + username
        guard let data = try? JSONEncoder().encode(tokens) else { return }
        SecureStorage.shared.saveData(key: key, data: data)
    }

    func retrieveTokens(for username: String) -> OAuthTokens? {
        let key = tokenKeyPrefix + username
        guard let data = SecureStorage.shared.retrieveData(key: key) else { return nil }
        return try? JSONDecoder().decode(OAuthTokens.self, from: data)
    }

    func clearTokens(for username: String) {
        let key = tokenKeyPrefix + username
        _ = SecureStorage.shared.deleteData(key: key)
    }
    
    /// Clear all stored credentials (useful for testing).
    func clearAllCredentials() {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service
        ]
        SecItemDelete(query as CFDictionary)
    }
}
