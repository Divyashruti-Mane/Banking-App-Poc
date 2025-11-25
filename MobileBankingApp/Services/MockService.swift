import Foundation

class MockService {
    static let shared = MockService()
    
    private init() {}
    
    func getMockUser() -> User {
        return User(username: "testUser", password: "", accounts: [getMockAccount()])
    }
    
    func getMockAccount() -> Account {
        return Account(accountNumber: "123456789", balance: 1000.0, accountType: "Checking")
    }
    
    func getMockTransactions() -> [Transaction] {
        return [
            Transaction(id: UUID(), amount: 100.0, date: Date(), type: .credit),
            Transaction(id: UUID(), amount: 200.0, date: Date(), type: .debit),
            Transaction(id: UUID(), amount: 50.0, date: Date(), type: .credit)
        ]
    }
    
    func getMockAccountStatement() -> [Transaction] {
        return getMockTransactions()
    }
    
    func transferFunds(amount: Double, toAccount: String) -> Bool {
        // Simulate a successful transfer
        return true
    }
    
    func getAccountSummary() -> Account {
        return getMockAccount()
    }
}
