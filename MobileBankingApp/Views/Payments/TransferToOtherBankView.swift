import SwiftUI

struct TransferToOtherBankView: View {
    @State private var accountNumber: String = ""
    @State private var amount: String = ""
    @State private var recipientBank: String = ""
    @State private var transferSuccess: Bool = false
    @State private var errorMessage: String = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Transfer Details")) {
                    TextField("Recipient Bank", text: $recipientBank)
                        .keyboardType(.default)
                    TextField("Account Number", text: $accountNumber)
                        .keyboardType(.numberPad)
                    TextField("Amount", text: $amount)
                        .keyboardType(.decimalPad)
                }
                
                Section {
                    Button(action: {
                        initiateTransfer()
                    }) {
                        Text("Transfer")
                            .frame(maxWidth: .infinity)
                    }
                    .disabled(accountNumber.isEmpty || amount.isEmpty || recipientBank.isEmpty)
                }
                
                if transferSuccess {
                    Text("Transfer Successful!")
                        .foregroundColor(.green)
                } else if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                }
            }
            .navigationTitle("Transfer to Other Bank")
        }
    }
    
    private func initiateTransfer() {
        // Here you would typically call your PaymentViewModel to handle the transfer logic
        // For demonstration, we'll simulate a successful transfer
        if let transferAmount = Double(amount), transferAmount > 0 {
            // Simulate a successful transfer
            transferSuccess = true
            errorMessage = ""
        } else {
            errorMessage = "Invalid amount entered."
            transferSuccess = false
        }
    }
}

struct TransferToOtherBankView_Previews: PreviewProvider {
    static var previews: some View {
        TransferToOtherBankView()
    }
}