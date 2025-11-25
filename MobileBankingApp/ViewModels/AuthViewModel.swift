import Foundation
import Combine

class AuthViewModel: ObservableObject {
    @Published var username: String = ""
    @Published var password: String = ""
    @Published var confirmPassword: String = ""
    @Published var isAuthenticated: Bool = false
    @Published var errorMessage: String = ""
    @Published var isRegistering: Bool = true  // Start with registration screen
    
    private var cancellables = Set<AnyCancellable>()
    private let authManager = AuthManager.shared
    private let oauth = OAuthManager.shared
    
    func register() {
        // Validate inputs
        if username.trimmingCharacters(in: .whitespaces).isEmpty {
            errorMessage = "Username cannot be empty."
            return
        }
        if password.count < 6 {
            errorMessage = "Password must be at least 6 characters long."
            return
        }
        if password != confirmPassword {
            errorMessage = "Passwords do not match."
            return
        }
        
        // Attempt registration - store a registration flag in Keychain
        if let error = authManager.register(username: username, password: password) {
            errorMessage = error
            return
        }

        // Successful registration: perform a mock OAuth token issuance so user has tokens
        oauth.startMockLogin(username: username, completion: { result in
            switch result {
            case .success(_):
                DispatchQueue.main.async {
                    self.errorMessage = ""
                    self.isRegistering = false
                    self.username = ""
                    self.password = ""
                    self.confirmPassword = ""
                }
            case .failure(let err):
                DispatchQueue.main.async {
                    self.errorMessage = "Registration succeeded but token issuance failed: \(err.localizedDescription)"
                }
            }
        })
    }
    
    func login() {
        // Validation
        if username.isEmpty || password.isEmpty {
            errorMessage = "Username and password cannot be empty."
            return
        }
        
        // Check if user is registered
        if !authManager.isUserRegistered(username: username) {
            errorMessage = "User not registered. Please register first."
            return
        }

        // Start mock OAuth login flow which issues tokens
        oauth.startMockLogin(username: username, completion: { result in
            DispatchQueue.main.async {
                switch result {
                case .success(_):
                    self.isAuthenticated = true
                    self.errorMessage = ""
                case .failure(_):
                    self.errorMessage = "Login failed"
                }
            }
        })
    }
    
    func logout() {
        // Logout logic
        isAuthenticated = false
        // Clear stored tokens if any for the current user
        authManager.clearTokens(for: username)
        username = ""
        password = ""
        confirmPassword = ""
        errorMessage = ""
        isRegistering = true  // Return to registration screen on logout
    }
    
    func switchMode() {
        // Toggle between registration and login modes
        isRegistering.toggle()
        errorMessage = ""
        password = ""
        confirmPassword = ""
    }
}
