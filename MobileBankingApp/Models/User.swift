import Foundation

// User references the shared Account and Transaction types in `Models/Account.swift` and
// `Models/Transaction.swift`. The duplicate type definitions were removed to avoid
// redeclaration collisions.
struct User {
    var username: String
    var password: String
    var accounts: [Account]
}