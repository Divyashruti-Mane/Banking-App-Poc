import SwiftUI

struct RegistrationView: View {
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var isRegistering: Bool = false
    @State private var registrationSuccess: Bool = false
    @State private var errorMessage: String?

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.brandPrimary.opacity(0.95),
                    Color.brandAccent.opacity(0.85)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("Create an Account")
                    .font(Typography.title)
                    .foregroundColor(.white)

                VStack(spacing: 12) {
                    TextField("Email", text: $username)
                        .textInputAutocapitalization(.never)
                        .disableAutocorrection(true)
                        .padding(12)
                        .background(Color.background)
                        .cornerRadius(8)

                    SecureField("Password", text: $password)
                        .padding(12)
                        .background(Color.background)
                        .cornerRadius(8)

                    SecureField("Confirm Password", text: $confirmPassword)
                        .padding(12)
                        .background(Color.background)
                        .cornerRadius(8)

                    if let errorMessage = errorMessage {
                        Text(errorMessage)
                            .foregroundColor(.danger)
                            .font(Typography.caption)
                    }

                    Button(action: register) {
                        Text(isRegistering ? "Registering..." : "Create Account")
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    .disabled(isRegistering)
                }
                .padding()
                .background(Color.white.opacity(0.95))
                .cornerRadius(16)
                .shadow(color: Color.black.opacity(0.15), radius: 12, x: 0, y: 8)
                .padding(.horizontal)

                Spacer()
            }
            .padding(.top, 40)
        }
    }

    private func register() {
        guard !username.isEmpty, !password.isEmpty, password == confirmPassword else {
            errorMessage = "Please fill in all fields and ensure passwords match."
            return
        }

        isRegistering = true
        errorMessage = nil

        // Simulate registration process
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            isRegistering = false
            registrationSuccess = true
        }
    }
}

struct RegistrationView_Previews: PreviewProvider {
    static var previews: some View {
        RegistrationView()
    }
}