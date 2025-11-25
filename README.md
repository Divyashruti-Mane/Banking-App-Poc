# Mobile Banking App

A modern, feature-rich iOS banking application built with **SwiftUI** and **MVVM** architecture, designed to deliver a seamless and secure digital banking experience.

---

## Key Features

- 🎯 **Vertical Account Dashboard** – View all your accounts in an elegantly designed vertical card layout with real-time balance display and quick action links
- 🌈 **Modern UI/UX** – Gradient-enhanced authentication screens, custom compact navigation bars, and responsive card-based layouts powered by a centralized design system
- 💳 **Account Management** – Browse account details, masked account numbers (last 4 digits), account types, and available balances
- 📊 **Transaction History** – View recent transactions with transaction IDs and comprehensive account statements
- 🔐 **Secure Authentication** – Mock OAuth 2.0 with PKCE flow and biometric authentication support

---

## Screenshots

| Dashboard | Account Cards | Login Screen |
|-----------|--------------|--------------|
| ![Dashboard](https://via.placeholder.com/250x500?text=Dashboard) | ![Accounts](https://via.placeholder.com/250x500?text=Accounts) | ![Login](https://via.placeholder.com/250x500?text=Login) |

---

## Getting Started

### Prerequisites

- **Xcode 15.0+**
- **iOS 15.0+** deployment target
- **Swift 5.9+**

### Installation & Setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com/yourusername/MobileBankingApp.git
   cd MobileBankingApp
   ```

2. **Open the project:**
   ```bash
   open MobileBankingApp.xcodeproj
   ```

3. **Build and run:**
   - Select the **MobileBankingApp** scheme
   - Choose a simulator or connected device
   - Press `Cmd + R` to build and run

4. **Run on Simulator (command line):**
   ```bash
   xcodebuild -project MobileBankingApp.xcodeproj \
     -scheme MobileBankingApp \
     -configuration Debug \
     -destination 'platform=iOS Simulator,name=iPhone 15'
   ```

---

## Project Structure

```
MobileBankingApp/
├── Models/                 # Data models (Account, Transaction, User)
├── Views/
│   ├── Authentication/     # Login & Registration with gradients
│   ├── Dashboard/          # Account summary with vertical cards
│   ├── Statements/         # Account statement details
│   ├── Transactions/       # Recent transactions list
│   ├── Design/             # Centralized design system
│   ├── Payments/           # Transfer functionality
│   └── Components/         # Reusable UI components
├── ViewModels/             # MVVM layer (Account, Auth, Payment, Transactions)
├── Services/               # API client, auth, storage, PDF generation
├── Security/               # Biometric authentication
├── Networking/             # API endpoints
└── Resources/              # Localizable strings, JSON data
```

---

## Architecture

The app follows the **MVVM (Model-View-ViewModel)** pattern:

- **Models:** Data structures for accounts, transactions, and users
- **Views:** SwiftUI components with reactive bindings
- **ViewModels:** State management and business logic
- **Services:** Networking, authentication, secure storage, and PDF generation

---

## Key Technologies

- **SwiftUI** – Modern declarative UI framework
- **Combine** – Reactive data flow with `@Published` and `@ObservedObject`
- **MVVM** – Clean architecture pattern
- **URLSession** – Network requests
- **LocalAuthentication** – Biometric support
- **PDFKit** – Statement PDF generation

---

## Build & Run

### Clean Build
```bash
xcodebuild -project MobileBankingApp.xcodeproj \
  -scheme MobileBankingApp \
  -configuration Debug \
  clean build
```

### Run Tests
```bash
xcodebuild -project MobileBankingApp.xcodeproj \
  -scheme MobileBankingApp \
  -configuration Debug \
  test
```

---

## Future Enhancements

- [ ] Real API integration (replace mock data with live backend)
- [ ] Payment scheduling and recurring transactions
- [ ] Bill pay functionality
- [ ] Investment tracking and portfolio management
- [ ] Dark mode support
- [ ] Multi-currency support
- [ ] Push notifications for transactions

---

## Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature-name`
3. Commit your changes: `git commit -m 'Add your feature'`
4. Push to the branch: `git push origin feature/your-feature-name`
5. Open a Pull Request

---

## License

This project is licensed under the **MIT License** – see the [LICENSE](LICENSE) file for details.

---

## Support

For issues, questions, or suggestions, please [open an issue](https://github.com/yourusername/MobileBankingApp/issues) on GitHub.

---

**Built with ❤️ using SwiftUI** | Last Updated: November 2025