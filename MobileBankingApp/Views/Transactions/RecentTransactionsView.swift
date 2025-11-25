import SwiftUI

struct RecentTransactionsView: View {
    @State private var searchText: String = ""
    @State private var selectedDate: Date? = nil
    @ObservedObject var viewModel: TransactionsViewModel

    var body: some View {
        NavigationView {
            VStack(spacing: 12) {
                // Search and filter
                HStack(spacing: 12) {
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.muted)
                        TextField("Search by reference or amount", text: $searchText)
                            .font(Typography.body)
                    }
                    .padding(10)
                    .background(Color.surface)
                    .cornerRadius(10)

                    Button(action: { selectedDate = nil }) {
                        Image(systemName: "calendar")
                            .foregroundColor(.brandPrimary)
                            .padding(10)
                            .background(Color.surface)
                            .cornerRadius(10)
                    }
                }
                .padding(.horizontal)

                if filteredTransactions.isEmpty {
                    VStack(spacing: 8) {
                        Text("No recent transactions")
                            .foregroundColor(.muted)
                        if !searchText.isEmpty {
                            Text("Try clearing the search filter")
                                .font(Typography.caption)
                                .foregroundColor(.muted)
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(filteredTransactions, id: \.id) { transaction in
                                TransactionRowView(transaction: transaction, onAppear: {
                                    if transaction == filteredTransactions.last {
                                        viewModel.loadMoreTransactions()
                                    }
                                })
                                .padding(.horizontal)
                            }
                        }
                        .padding(.top)
                    }
                }
            }
            .navigationTitle("Recent Transactions")
            .background(Color.background.ignoresSafeArea())
            .onAppear {
                viewModel.fetchRecentTransactions()
            }
        }
    }

    // Filtered transactions based on search and date
    var filteredTransactions: [Transaction] {
        viewModel.recentTransactions.filter { transaction in
            matchesSearch(transaction) && matchesDate(transaction)
        }
    }


    private func matchesSearch(_ transaction: Transaction) -> Bool {
        if searchText.isEmpty { return true }
        let refMatch = transaction.id.uuidString.lowercased().contains(searchText.lowercased())
        let amountMatch = String(format: "%.2f", transaction.amount).contains(searchText)
        return refMatch || amountMatch
    }

    private func matchesDate(_ transaction: Transaction) -> Bool {
        guard let selected = selectedDate else { return true }
        let calendar = Calendar.current
        return calendar.isDate(transaction.date, inSameDayAs: selected)
    }

}

private let dateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .short
    formatter.timeStyle = .none
    return formatter
}()

// Separate transaction row view to reduce type-checking complexity
struct TransactionRowView: View {
    let transaction: Transaction
    let onAppear: () -> Void

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(dateFormatter.string(from: transaction.date))
                    .font(Typography.caption)
                    .foregroundColor(.muted)
                Text(transaction.id.uuidString.prefix(12) + "...")
                    .font(Typography.headline)
                    .foregroundColor(.brandPrimary)
            }
            Spacer()
            VStack(alignment: .trailing) {
                Text(String(format: "$%.2f", transaction.amount))
                    .font(Typography.headline)
                    .foregroundColor(transaction.amount < 0 ? .danger : .success)
                Text(transaction.type.rawValue)
                    .font(Typography.caption)
                    .foregroundColor(.muted)
            }
        }
        .padding()
        .background(Color.surface)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.03), radius: 6, x: 0, y: 2)
        .onAppear(perform: onAppear)
    }
}

