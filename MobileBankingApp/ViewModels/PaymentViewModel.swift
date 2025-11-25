import Foundation
import Combine

class PaymentViewModel: ObservableObject {
    @Published var amount: String = ""
    @Published var recipientAccount: String = ""
    @Published var paymentStatus: String = ""
    
    private var cancellables = Set<AnyCancellable>()
    
    func transferFunds(to account: String, amount: Double) {
        // Validate input
        guard !account.isEmpty, amount > 0 else {
            paymentStatus = "Invalid account or amount."
            return
        }
        
        // Simulate a network request for fund transfer
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            // Here you would typically call your API client to process the payment
            self.paymentStatus = "Transfer of \(amount) to \(account) was successful."
        }
    }
    
    func resetPayment() {
        amount = ""
        recipientAccount = ""
        paymentStatus = ""
    }
}