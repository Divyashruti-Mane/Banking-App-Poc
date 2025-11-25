import Foundation

struct Validators {
    static func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Z|a-z]{2,}"
        let emailTest = NSPredicate(format: "SELF MATCHES %@", emailRegEx)
        return emailTest.evaluate(with: email)
    }

    static func isValidPassword(_ password: String) -> Bool {
        // Password must be at least 8 characters, contain at least one uppercase letter, one lowercase letter, and one number
        let passwordRegEx = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)[A-Za-z\\d]{8,}$"
        let passwordTest = NSPredicate(format: "SELF MATCHES %@", passwordRegEx)
        return passwordTest.evaluate(with: password)
    }

    static func isValidAccountNumber(_ accountNumber: String) -> Bool {
        // Assuming account number should be exactly 10 digits
        let accountNumberRegEx = "^[0-9]{10}$"
        let accountNumberTest = NSPredicate(format: "SELF MATCHES %@", accountNumberRegEx)
        return accountNumberTest.evaluate(with: accountNumber)
    }
}