import SwiftUI

struct ContentView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @StateObject private var accountViewModel = AccountViewModel()
    @StateObject private var transactionsViewModel = TransactionsViewModel()
    
    var body: some View {
        TabView {
            // Dashboard Tab -> use the redesigned AccountSummaryView with tiles
            NavigationView {
                AccountSummaryView(accountViewModel: accountViewModel)
                    .navigationBarItems(trailing: logoutButton)
            }
            .tabItem {
                Label("Dashboard", systemImage: "house.fill")
            }
            
            // Transactions Tab
            NavigationView {
                RecentTransactionsView(viewModel: transactionsViewModel)
                    .navigationBarTitle("Recent Transactions", displayMode: .inline)
            }
            .tabItem {
                Label("Transactions", systemImage: "arrow.left.arrow.right")
            }
            
            // Statements Tab
            NavigationView {
                AccountStatementView(accountViewModel: accountViewModel)
                    .navigationBarTitle("Statements", displayMode: .inline)
            }
            .tabItem {
                Label("Statements", systemImage: "doc.text.fill")
            }
        }
        .onAppear {
            accountViewModel.fetchAccountDetails()
            transactionsViewModel.fetchRecentTransactions()
        }
    }
    
    private var logoutButton: some View {
        Button(action: {
            authViewModel.logout()
        }) {
            Image(systemName: "rectangle.portrait.and.arrow.right")
                .foregroundColor(.red)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
