import SwiftUI

struct AccountSummaryView: View {
    @ObservedObject var accountViewModel: AccountViewModel

    var body: some View {
        NavigationView {
            ScrollView {
            VStack(spacing: 16) {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Account Summary")
                                .font(Typography.headline)
                                .foregroundColor(.brandPrimary)
                            Text("Overview of your accounts")
                                .font(Typography.caption)
                                .foregroundColor(.muted)
                        }
                        Spacer()
                    }
                    .padding(.horizontal)
                
                    if accountViewModel.accounts.isEmpty {
                        VStack(spacing: 10) {
                            Text(accountViewModel.errorMessage ?? "No accounts available")
                                .foregroundColor(.muted)
                            Button("Reload") {
                                accountViewModel.fetchAccountDetails()
                            }
                            .buttonStyle(SecondaryButtonStyle())
                            .frame(maxWidth: 200)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                    } else {
                        // Vertical list of account cards
                        VStack(spacing: 12) {
                            ForEach(accountViewModel.accounts, id: \.accountNumber) { account in
                                VStack(alignment: .leading, spacing: 12) {
                                    HStack(alignment: .top) {
                                        VStack(alignment: .leading, spacing: 6) {
                                            Text(account.accountType)
                                                .font(Typography.headline)
                                                .foregroundColor(.brandPrimary)
                                            Text("•••• \(account.accountNumber.suffix(4))")
                                                .font(Typography.caption)
                                                .foregroundColor(.muted)
                                        }
                                        Spacer()
                                        Image(systemName: "creditcard.fill")
                                            .foregroundColor(.brandAccent)
                                            .font(.system(size: 24))
                                    }

                                    Divider()

                                    Text(String(format: "$%.2f", account.balance))
                                        .font(.system(size: 24, weight: .bold, design: .rounded))
                                        .foregroundColor(account.balance >= 0 ? .brandPrimary : .danger)

                                    HStack {
                                        Text("Available Balance")
                                            .font(Typography.body)
                                            .foregroundColor(.muted)
                                        Spacer()
                                        NavigationLink(destination: AccountStatementView(accountViewModel: accountViewModel)) {
                                            HStack(spacing: 4) {
                                                Text("View Statement")
                                                    .font(Typography.body)
                                                Image(systemName: "chevron.right")
                                                    .font(.system(size: 14, weight: .semibold))
                                            }
                                            .foregroundColor(.brandAccent)
                                        }
                                    }
                                }
                                .padding(16)
                                .background(Color.surface)
                                .cornerRadius(14)
                                .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(Color.background, lineWidth: 1)
                                )
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top, 8)
                    }
                }
            }
            .navigationBarHidden(true)
        }
        .onAppear {
            accountViewModel.fetchAccountDetails()
        }
    }
}

struct AccountSummaryView_Previews: PreviewProvider {
    static var previews: some View {
        AccountSummaryView(accountViewModel: AccountViewModel())
    }
}
