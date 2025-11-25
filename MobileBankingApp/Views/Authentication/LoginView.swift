import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var isSecure: Bool = true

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
                VStack(spacing: 6) {
                    Text(authViewModel.isRegistering ? "Create Account" : "Welcome Back")
                        .font(Typography.title)
                        .foregroundColor(.white)

                    Text(authViewModel.isRegistering ? "Register to manage your finances" : "Sign in to your account")
                        .font(Typography.body)
                        .foregroundColor(.white.opacity(0.85))
                }

                VStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Username")
                            .font(Typography.caption)
                            .foregroundColor(.muted)
                        TextField("jane.doe@example.com", text: $authViewModel.username)
                            .textInputAutocapitalization(.never)
                            .disableAutocorrection(true)
                            .padding(12)
                            .background(Color.background)
                            .cornerRadius(8)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Password")
                            .font(Typography.caption)
                            .foregroundColor(.muted)
                        if isSecure {
                            SecureField("••••••••", text: $authViewModel.password)
                                .padding(12)
                                .background(Color.background)
                                .cornerRadius(8)
                        } else {
                            TextField("Password", text: $authViewModel.password)
                                .padding(12)
                                .background(Color.background)
                                .cornerRadius(8)
                        }
                    }

                    if authViewModel.isRegistering {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Confirm Password")
                                .font(Typography.caption)
                                .foregroundColor(.muted)
                            if isSecure {
                                SecureField("••••••••", text: $authViewModel.confirmPassword)
                                    .padding(12)
                                    .background(Color.background)
                                    .cornerRadius(8)
                            } else {
                                TextField("Confirm Password", text: $authViewModel.confirmPassword)
                                    .padding(12)
                                    .background(Color.background)
                                    .cornerRadius(8)
                            }
                        }
                    }

                    if !authViewModel.errorMessage.isEmpty {
                        Text(authViewModel.errorMessage)
                            .font(Typography.caption)
                            .foregroundColor(.danger)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    Button(action: {
                        if authViewModel.isRegistering {
                            authViewModel.register()
                        } else {
                            authViewModel.login()
                        }
                    }) {
                        Text(authViewModel.isRegistering ? "Create Account" : "Sign In")
                    }
                    .buttonStyle(PrimaryButtonStyle())

                    Button(action: { isSecure.toggle() }) {
                        Text(isSecure ? "Show Password" : "Hide Password")
                            .font(Typography.body)
                            .foregroundColor(.brandPrimary)
                    }

                    Button(action: { authViewModel.switchMode() }) {
                        Text(authViewModel.isRegistering ? "Already have an account? Sign In" : "Create an account")
                            .font(Typography.body)
                            .foregroundColor(.muted)
                    }
                }
                .padding()
                .background(Color.white.opacity(0.95))
                .cornerRadius(16)
                .shadow(color: Color.black.opacity(0.15), radius: 12, x: 0, y: 8)
                .padding(.horizontal)
                .padding()
                .cardStyle()
                .padding(.horizontal)

                Spacer()
            }
            .padding(.top, 40)
        }
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
            .environmentObject(AuthViewModel())
    }
}