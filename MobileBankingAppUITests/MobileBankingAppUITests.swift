import XCTest

class MobileBankingAppUITests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testExample() throws {
        let app = XCUIApplication()
        app.launch()

        // Example test for login
        let loginButton = app.buttons["Login"]
        XCTAssertTrue(loginButton.exists)

        // Add more UI tests as needed
    }
}