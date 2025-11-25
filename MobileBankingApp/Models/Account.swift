import Foundation

// Account model used by the app. Make it Codable so it can be decoded from
// API responses when needed.
struct Account: Codable {
    let accountNumber: String
    var balance: Double
    let accountType: String

    init(accountNumber: String, balance: Double, accountType: String) {
        self.accountNumber = accountNumber
        self.balance = balance
        self.accountType = accountType
    }

    mutating func deposit(amount: Double) {
        balance += amount
    }

    mutating func withdraw(amount: Double) {
        if amount <= balance {
            balance -= amount
        } else {
            print("Insufficient funds")
        }
    }
}