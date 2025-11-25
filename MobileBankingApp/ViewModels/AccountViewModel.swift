import Foundation
import Combine

class AccountViewModel: ObservableObject {
    @Published var account: Account?
    @Published var accounts: [Account] = []
    @Published var recentTransactions: [Transaction] = []
    @Published var accountStatements: [Transaction] = []
    @Published var errorMessage: String?
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        fetchAccountDetails()
        fetchRecentTransactions()
        fetchAccountStatements()
    }
    
    func fetchAccountDetails() {
        // Load accounts from JSON in the main bundle, with a couple of fallbacks for development
        let decoder = JSONDecoder()

        func decodeAccounts(from url: URL) -> [Account]? {
            guard let data = try? Data(contentsOf: url) else { return nil }
            return try? decoder.decode([Account].self, from: data)
        }

        // 1) Bundle resource
        if let url = Bundle.main.url(forResource: "accounts", withExtension: "json"),
           let decoded = decodeAccounts(from: url) {
            self.accounts = decoded
            self.account = decoded.first
            print("AccountViewModel: loaded accounts.json from bundle: \(url.path)")
            return
        }

        // 2) Look inside the app bundle resources folder (useful when resources are nested)
        if let resourceURL = Bundle.main.resourceURL?.appendingPathComponent("MobileBankingApp/Resources/accounts.json"),
           FileManager.default.fileExists(atPath: resourceURL.path),
           let decoded = decodeAccounts(from: resourceURL) {
            self.accounts = decoded
            self.account = decoded.first
            print("AccountViewModel: loaded accounts.json from bundle resourceURL: \(resourceURL.path)")
            return
        }

        // 3) Development fallback: relative path from current working directory
        let cwd = FileManager.default.currentDirectoryPath
        let devPath = URL(fileURLWithPath: cwd).appendingPathComponent("MobileBankingApp/Resources/accounts.json")
        if FileManager.default.fileExists(atPath: devPath.path), let decoded = decodeAccounts(from: devPath) {
            self.accounts = decoded
            self.account = decoded.first
            print("AccountViewModel: loaded accounts.json from dev path: \(devPath.path)")
            return
        }

        self.errorMessage = "Failed to load accounts.json (looked in bundle and project)"
        print("AccountViewModel: Failed to load accounts.json. Bundle paths: ", Bundle.main.paths(forResourcesOfType: "json", inDirectory: nil))
    }
    
    func fetchRecentTransactions() {
        // Load transactions from JSON in the main bundle
        if let url = Bundle.main.url(forResource: "transactions", withExtension: "json"),
           let data = try? Data(contentsOf: url) {
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            if let decoded = try? decoder.decode([Transaction].self, from: data) {
                self.recentTransactions = decoded
                return
            }
        }
        self.errorMessage = "Failed to load transactions.json from bundle"
    }

    func fetchAccountStatements() {
        // For demo, use same as recentTransactions
        self.accountStatements = self.recentTransactions
    }
    
    func clearError() {
        errorMessage = nil
    }
}
