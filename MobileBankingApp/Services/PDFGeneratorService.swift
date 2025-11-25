import Foundation
import PDFKit

// Service to generate PDF statements from transactions.
class PDFGeneratorService {
    static let shared = PDFGeneratorService()
    
    private init() {}
    
    /// Generate a PDF statement from transactions.
    /// Returns the PDF data.
    func generateStatementPDF(transactions: [Transaction], accountNumber: String) -> Data? {
        let pdfRenderer = UIGraphicsPDFRenderer(bounds: CGRect(x: 0, y: 0, width: 612, height: 792))
        
        let data = pdfRenderer.pdfData { context in
            context.beginPage()
            
            let titleFont = UIFont.boldSystemFont(ofSize: 24)
            let sectionFont = UIFont.boldSystemFont(ofSize: 14)
            let bodyFont = UIFont.systemFont(ofSize: 12)
            
            var yPosition: CGFloat = 40
            
            // Title
            let title = "Account Statement"
            title.draw(at: CGPoint(x: 40, y: yPosition), withAttributes: [.font: titleFont])
            yPosition += 40
            
            // Account Number
            let accountText = "Account: \(accountNumber)"
            accountText.draw(at: CGPoint(x: 40, y: yPosition), withAttributes: [.font: sectionFont])
            yPosition += 20
            
            // Date Range
            let dateFormatter = DateFormatter()
            dateFormatter.dateStyle = .medium
            let dateRange = "Statement Date: \(dateFormatter.string(from: Date()))"
            dateRange.draw(at: CGPoint(x: 40, y: yPosition), withAttributes: [.font: bodyFont])
            yPosition += 30
            
            // Transactions Header
            "Transactions".draw(at: CGPoint(x: 40, y: yPosition), withAttributes: [.font: sectionFont])
            yPosition += 20
            
            // Column Headers
            let columns = ["Date", "Transaction ID", "Amount"]
            let columnPositions: [CGFloat] = [40, 200, 450]
            
            for (index, column) in columns.enumerated() {
                column.draw(at: CGPoint(x: columnPositions[index], y: yPosition), withAttributes: [.font: bodyFont])
            }
            yPosition += 20
            
            // Draw line separator
            let linePath = UIBezierPath()
            linePath.move(to: CGPoint(x: 40, y: yPosition))
            linePath.addLine(to: CGPoint(x: 570, y: yPosition))
            UIColor.gray.setStroke()
            linePath.lineWidth = 1
            linePath.stroke()
            yPosition += 10
            
            // Transactions
            // Only include the last 10 transactions (most recent)
            let sortedTransactions = transactions.sorted { $0.date > $1.date }
            let last10 = Array(sortedTransactions.prefix(10))
            for transaction in last10 {
                let dateStr = dateFormatter.string(from: transaction.date)
                let idStr = transaction.id.uuidString
                let amountStr = String(format: "$%.2f", transaction.amount)
                dateStr.draw(at: CGPoint(x: columnPositions[0], y: yPosition), withAttributes: [.font: bodyFont])
                idStr.draw(at: CGPoint(x: columnPositions[1], y: yPosition), withAttributes: [.font: bodyFont])
                amountStr.draw(at: CGPoint(x: columnPositions[2], y: yPosition), withAttributes: [.font: bodyFont])
                yPosition += 20
                // Check if we need a new page
                if yPosition > 750 {
                    context.beginPage()
                    yPosition = 40
                }
            }
            
            // Summary
            yPosition += 20
            let linePath2 = UIBezierPath()
            linePath2.move(to: CGPoint(x: 40, y: yPosition))
            linePath2.addLine(to: CGPoint(x: 570, y: yPosition))
            UIColor.gray.setStroke()
            linePath2.lineWidth = 1
            linePath2.stroke()
            yPosition += 15
            
            let totalAmount = transactions.reduce(0) { $0 + $1.amount }
            let totalStr = "Total: \(String(format: "$%.2f", totalAmount))"
            totalStr.draw(at: CGPoint(x: 450, y: yPosition), withAttributes: [.font: sectionFont])
        }
        
        return data
    }
    
    /// Save PDF to app's Documents directory and return the file URL.
    func savePDFToDocuments(pdfData: Data, filename: String) -> URL? {
        guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            return nil
        }
        
        let fileURL = documentsDirectory.appendingPathComponent(filename)
        
        do {
            try pdfData.write(to: fileURL)
            return fileURL
        } catch {
            print("Failed to save PDF: \(error)")
            return nil
        }
    }
    
    /// Get list of saved PDF statements.
    func getSavedStatements() -> [URL] {
        guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            return []
        }
        
        do {
            let files = try FileManager.default.contentsOfDirectory(at: documentsDirectory, includingPropertiesForKeys: nil)
            return files.filter { $0.pathExtension == "pdf" }.sorted { $0.lastPathComponent > $1.lastPathComponent }
        } catch {
            print("Failed to get saved statements: \(error)")
            return []
        }
    }
}
