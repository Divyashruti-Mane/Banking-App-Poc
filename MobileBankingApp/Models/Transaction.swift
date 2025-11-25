import Foundation
// Unified Transaction model used throughout the app.
// Conforms to Identifiable and Codable so it can be used in Lists
// and easily decoded from API responses.
struct Transaction: Identifiable, Codable, Equatable {
    let id: UUID
    let amount: Double
    let date: Date
    let type: TransactionType
}

enum TransactionType: String, Codable {
    case debit = "Debit"
    case credit = "Credit"
    case deposit = "Deposit"
    case withdrawal = "Withdrawal"
    case transfer = "Transfer"

    // Case-insensitive decoding to be tolerant of JSON value casing
    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let raw = try container.decode(String.self)
        switch raw.lowercased() {
        case "debit": self = .debit
        case "credit": self = .credit
        case "deposit": self = .deposit
        case "withdrawal": self = .withdrawal
        case "transfer": self = .transfer
        default:
            // Fallback: try matching raw value exactly or default to debit
            if let matched = TransactionType(rawValue: raw) {
                self = matched
            } else {
                self = .debit
            }
        }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(self.rawValue)
    }
}
