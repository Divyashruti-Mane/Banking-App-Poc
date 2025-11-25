import SwiftUI

struct TransferWithinBankView: View {
    @State private var amount: String = ""
    @State private var fromAccount: String = ""
    @State private var toAccount: String = ""
    @State private var transferSuccess: Bool = false
    @State private var errorMessage: String = ""

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Transfer Details")) {
                    TextField("From Account", text: $fromAccount)
                        .keyboardType(.numberPad)
                    TextField("To Account", text: $toAccount)
                        .keyboardType(.numberPad)
                    TextField("Amount", text: $amount)
                        .keyboardType(.decimalPad)
                }
                
                Section {
                    Button(action: {
                        performTransfer()
                    }) {
                        Text("Transfer")
                            .frame(maxWidth: .infinity)
                    }
                    .disabled(amount.isEmpty || fromAccount.isEmpty || toAccount.isEmpty)
                }
                
                if transferSuccess {
                    Section {
                        Text("Transfer Successful!")
                            .foregroundColor(.green)
                    }
                } else if !errorMessage.isEmpty {
                    Section {
                        Text(errorMessage)
                            .foregroundColor(.red)
                    }
                }
            }
            .navigationTitle("Transfer Within Bank")
        }
    }
    
    private func performTransfer() {
        // Here you would typically call a ViewModel or Service to handle the transfer logic
        // For demonstration, we will simulate a successful transfer
        if let transferAmount = Double(amount), transferAmount > 0 {
            // Simulate transfer logic
            transferSuccess = true
            errorMessage = ""
        } else {
            errorMessage = "Invalid amount entered."
            transferSuccess = false
        }
    }
}

struct TransferWithinBankView_Previews: PreviewProvider {
    static var previews: some View {
        TransferWithinBankView()
    }
}