import SwiftUI
import PDFKit

struct AccountStatementView: View {
    @State private var fromDate: Date = Calendar.current.date(byAdding: .month, value: -1, to: Date()) ?? Date()
    @State private var toDate: Date = Date()
    @ObservedObject var accountViewModel: AccountViewModel
    @State private var savedStatements: [URL] = []
    @State private var selectedPDF: URL?
    @State private var showPDFViewer = false

    var body: some View {
        VStack {
            // Date range filter UI
            HStack {
                VStack(alignment: .leading) {
                    Text("From:")
                    DatePicker("", selection: $fromDate, displayedComponents: .date)
                        .labelsHidden()
                }
                VStack(alignment: .leading) {
                    Text("To:")
                    DatePicker("", selection: $toDate, in: fromDate...Date(), displayedComponents: .date)
                        .labelsHidden()
                }
                Button(action: generateStatementForDateRange) {
                    Text("Generate PDF")
                        .padding(8)
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
            }
            .padding(.horizontal)
            .padding(.top, 8)
            if savedStatements.isEmpty {
                VStack(spacing: 20) {
                    Text("No Statements Available")
                        .font(.headline)
                        .foregroundColor(.gray)
                    
                    Button(action: generateAndSaveStatement) {
                        Text("Generate Statement")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .padding()
                }
            } else {
                List(savedStatements, id: \.self) { pdfURL in
                    Button(action: {
                        print("AccountStatementView: statement tapped: \(pdfURL.lastPathComponent)")
                        // Generate and display a dummy PDF when a statement is tapped.
                        let pdfService = PDFGeneratorService.shared
                        if let data = pdfService.generateStatementPDF(transactions: [], accountNumber: "Dummy Account") {
                            print("AccountStatementView: generated PDF, \(data.count) bytes")
                            let tmpURL = FileManager.default.temporaryDirectory.appendingPathComponent("DummyStatement.pdf")
                            do {
                                try data.write(to: tmpURL, options: .atomic)
                                print("AccountStatementView: wrote temp PDF to \(tmpURL.path)")
                                selectedPDF = tmpURL
                                print("AccountStatementView: set selectedPDF, now showing viewer")
                                showPDFViewer = true
                            } catch {
                                print("AccountStatementView: failed to write temp PDF: \(error)")
                                selectedPDF = pdfURL
                                showPDFViewer = true
                            }
                        } else {
                            print("AccountStatementView: PDF generation failed")
                            selectedPDF = pdfURL
                            showPDFViewer = true
                        }
                    }) {
                        HStack {
                            Image(systemName: "doc.pdf.fill")
                                .foregroundColor(.red)
                            VStack(alignment: .leading) {
                                Text(pdfURL.lastPathComponent)
                                    .font(.headline)
                                    .lineLimit(1)
                                Text("Tap to view")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.gray)
                        }
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
        }
        .onAppear {
            loadSavedStatements()
            // Generate a statement if none exist
            if savedStatements.isEmpty {
                generateAndSaveStatement()
            }
        }
        .onChange(of: showPDFViewer) { newValue in
            print("AccountStatementView: showPDFViewer changed to \(newValue), selectedPDF=\(selectedPDF?.lastPathComponent ?? "nil")")
        }
        .sheet(isPresented: $showPDFViewer) {
            if let pdf = selectedPDF {
                PDFViewerSheet(pdfURL: pdf)
            } else {
                Text("No PDF selected")
            }
        }
    }
    
    // Generate and save statement for selected date range
    private func generateStatementForDateRange() {
        let pdfService = PDFGeneratorService.shared
        let accountNumber = accountViewModel.accounts.first?.accountNumber ?? "Unknown"
        // Filter transactions in date range
        let filtered = accountViewModel.accountStatements.filter { $0.date >= fromDate && $0.date <= toDate }
        if let pdfData = pdfService.generateStatementPDF(transactions: filtered, accountNumber: accountNumber) {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd_HH-mm-ss"
            let filename = "Statement_\(dateFormatter.string(from: fromDate))_to_\(dateFormatter.string(from: toDate)).pdf"
            if let _ = pdfService.savePDFToDocuments(pdfData: pdfData, filename: filename) {
                loadSavedStatements()
            }
        }
    }
    
    private func loadSavedStatements() {
        savedStatements = PDFGeneratorService.shared.getSavedStatements()
    }
    
    private func generateAndSaveStatement() {
        let pdfService = PDFGeneratorService.shared
        
        // Get account number from viewModel
        let accountNumber = accountViewModel.accounts.first?.accountNumber ?? "Unknown"
        
        // Generate PDF
        if let pdfData = pdfService.generateStatementPDF(
            transactions: accountViewModel.accountStatements,
            accountNumber: accountNumber
        ) {
            // Save to Documents
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd_HH-mm-ss"
            let filename = "Statement_\(dateFormatter.string(from: Date())).pdf"
            
            if let _ = pdfService.savePDFToDocuments(pdfData: pdfData, filename: filename) {
                loadSavedStatements()
            }
        }
    }
}

// PDF Viewer Sheet
struct PDFViewerSheet: View {
    let pdfURL: URL
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            PDFViewerContainer(pdfURL: pdfURL)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Done") {
                            dismiss()
                        }
                    }
                }
        }
    }
}

// Wrapper to load PDF data and pass to UIViewControllerRepresentable
struct PDFViewerContainer: View {
    let pdfURL: URL
    @State private var pdfData: Data?
    
    var body: some View {
        ZStack {
            if let pdfData = pdfData {
                PDFViewerController(pdfData: pdfData)
                    .edgesIgnoringSafeArea(.all)
            } else {
                VStack {
                    ProgressView()
                    Text("Loading PDF...")
                        .foregroundColor(.gray)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
        .onAppear {
            loadPDF()
        }
    }
    
    private func loadPDF() {
        print("PDFViewerContainer: attempting to load from \(pdfURL.path)")
        
        // First, try to load from file
        do {
            let data = try Data(contentsOf: pdfURL)
            print("PDFViewerContainer: loaded \(data.count) bytes from file")
            pdfData = data
        } catch {
            print("PDFViewerContainer: file load failed: \(error), generating test PDF")
            // If file load fails, generate a test PDF on the fly
            if let testData = generateTestPDF() {
                print("PDFViewerContainer: generated test PDF with \(testData.count) bytes")
                pdfData = testData
            }
        }
    }
    
    private func generateTestPDF() -> Data? {
        let pdfRenderer = UIGraphicsPDFRenderer(bounds: CGRect(x: 0, y: 0, width: 612, height: 792))
        
        let data = pdfRenderer.pdfData { context in
            context.beginPage()
            
            let titleFont = UIFont.boldSystemFont(ofSize: 28)
            let bodyFont = UIFont.systemFont(ofSize: 14)
            
            var yPos: CGFloat = 50
            
            // Title
            let title = "TEST PDF"
            title.draw(at: CGPoint(x: 40, y: yPos), withAttributes: [.font: titleFont, .foregroundColor: UIColor.black])
            yPos += 50
            
            // Body text
            let text = "This is a test PDF generated in the viewer.\nIf you see this, the PDF viewer is working correctly."
            (text as NSString).draw(in: CGRect(x: 40, y: yPos, width: 500, height: 200), withAttributes: [.font: bodyFont, .foregroundColor: UIColor.black])
        }
        
        return data
    }
}

// UIViewControllerRepresentable for PDFView
struct PDFViewerController: UIViewControllerRepresentable {
    let pdfData: Data
    
    func makeUIViewController(context: Context) -> PDFKitViewController {
        return PDFKitViewController(pdfData: pdfData)
    }
    
    func updateUIViewController(_ uiViewController: PDFKitViewController, context: Context) {}
}

// Custom UIViewController wrapping PDFView
class PDFKitViewController: UIViewController {
    let pdfData: Data
    let pdfView = PDFView()
    
    init(pdfData: Data) {
        self.pdfData = pdfData
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        print("PDFKitViewController: viewDidLoad called")
        
        view.backgroundColor = .white
        pdfView.backgroundColor = .white

        view.addSubview(pdfView)
        pdfView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            pdfView.topAnchor.constraint(equalTo: view.topAnchor),
            pdfView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            pdfView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            pdfView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        // Configure PDFView for proper display
        pdfView.autoScales = true
        pdfView.displayMode = .singlePageContinuous
        pdfView.displayDirection = .vertical
        pdfView.displaysPageBreaks = true

        print("PDFKitViewController: creating PDFDocument from \(pdfData.count) bytes")
        
        // Load PDF from Data
        if let document = PDFDocument(data: pdfData) {
            print("PDFKitViewController: PDF loaded successfully, pageCount=\(document.pageCount)")
            pdfView.document = document
            print("PDFKitViewController: document assigned to pdfView")
        } else {
            print("PDFKitViewController: FAILED to create PDFDocument from data")
            // Add a fallback label so we can see something
            let label = UILabel()
            label.text = "Failed to load PDF"
            label.textAlignment = .center
            label.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(label)
            NSLayoutConstraint.activate([
                label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
            ])
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        print("PDFKitViewController: viewDidAppear called, pdfView.document = \(pdfView.document != nil)")
    }
}

struct AccountStatementView_Previews: PreviewProvider {
    static var previews: some View {
        AccountStatementView(accountViewModel: AccountViewModel())
    }
}
