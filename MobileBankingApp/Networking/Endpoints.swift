import Foundation

struct Endpoints {
    static let baseURL = "https://api.mobilebankingapp.com"

    static let register = "\(baseURL)/auth/register"
    static let login = "\(baseURL)/auth/login"
    static let accountSummary = "\(baseURL)/account/summary"
    static let recentTransactions = "\(baseURL)/account/transactions/recent"
    static let accountStatement = "\(baseURL)/account/statement"
    static let transferWithinBank = "\(baseURL)/payments/transfer/within"
    static let transferToOtherBank = "\(baseURL)/payments/transfer/other"
}