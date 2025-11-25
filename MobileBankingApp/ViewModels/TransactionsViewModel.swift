import Foundation
import Combine

class TransactionsViewModel: ObservableObject {
    @Published var recentTransactions: [Transaction] = []
    private var allTransactions: [Transaction] = []
    private let pageSize = 10
    private var currentPage = 0
    @Published var accountStatements: [Transaction] = []
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        fetchRecentTransactions()
        fetchAccountStatements()
    }
    
    func fetchRecentTransactions() {
        // Load transactions from JSON in the main bundle, with fallbacks
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601

        func decodeTransactions(from url: URL) -> [Transaction]? {
            guard let data = try? Data(contentsOf: url) else { return nil }
            return try? decoder.decode([Transaction].self, from: data)
        }

        // 1) Bundle resource
        if let url = Bundle.main.url(forResource: "transactions", withExtension: "json"),
           let decoded = decodeTransactions(from: url) {
            let sorted = decoded.sorted { $0.date > $1.date }
            self.allTransactions = sorted
            self.currentPage = 0
            loadMoreTransactions()
            print("TransactionsViewModel: loaded transactions.json from bundle: \(url.path)")
            return
        }

        // 2) Resource in nested folder inside bundle
        if let resourceURL = Bundle.main.resourceURL?.appendingPathComponent("MobileBankingApp/Resources/transactions.json"),
           FileManager.default.fileExists(atPath: resourceURL.path),
           let decoded = decodeTransactions(from: resourceURL) {
            let sorted = decoded.sorted { $0.date > $1.date }
            self.allTransactions = sorted
            self.currentPage = 0
            loadMoreTransactions()
            print("TransactionsViewModel: loaded transactions.json from bundle resourceURL: \(resourceURL.path)")
            return
        }

        // 3) Development fallback: relative path from current working directory
        let cwd = FileManager.default.currentDirectoryPath
        let devPath = URL(fileURLWithPath: cwd).appendingPathComponent("MobileBankingApp/Resources/transactions.json")
        if FileManager.default.fileExists(atPath: devPath.path), let decoded = decodeTransactions(from: devPath) {
            let sorted = decoded.sorted { $0.date > $1.date }
            self.allTransactions = sorted
            self.currentPage = 0
            loadMoreTransactions()
            print("TransactionsViewModel: loaded transactions.json from dev path: \(devPath.path)")
            return
        }

        print("TransactionsViewModel: Failed to load transactions.json. Bundle paths: ", Bundle.main.paths(forResourcesOfType: "json", inDirectory: nil))
    }

    func loadMoreTransactions() {
        let start = currentPage * pageSize
        let end = min(start + pageSize, allTransactions.count)
        guard start < end else { return }
        let nextPage = Array(allTransactions[start..<end])
        if currentPage == 0 {
            self.recentTransactions = nextPage
        } else {
            self.recentTransactions.append(contentsOf: nextPage)
        }
        currentPage += 1
    }
    
    func fetchAccountStatements() {
        // For demo, use same as allTransactions
        self.accountStatements = self.allTransactions
    }
}