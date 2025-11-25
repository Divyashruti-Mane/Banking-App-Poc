import SwiftUI

@main
struct MobileBankingApp: App {
    @StateObject private var authViewModel = AuthViewModel()
    @StateObject private var accountViewModel = AccountViewModel()
    @StateObject private var paymentViewModel = PaymentViewModel()
    @StateObject private var transactionsViewModel = TransactionsViewModel()

    var body: some Scene {
        WindowGroup {
            if authViewModel.isAuthenticated {
                ContentView()
                    .environmentObject(authViewModel)
                    .environmentObject(accountViewModel)
                    .environmentObject(paymentViewModel)
                    .environmentObject(transactionsViewModel)
            } else {
                LoginView()
                    .environmentObject(authViewModel)
            }
        }
    }
}