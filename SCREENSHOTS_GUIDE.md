# Mobile Banking App - Screenshots & Screen Flow Guide

This document provides detailed descriptions of each screen in the Mobile Banking App, including visual design, layout, and user interactions.

---

## 📱 Screen Overview

### 1. **Login Screen**

**Visual Description:**
- **Background:** Linear gradient from deep blue (#003D82) to teal (#00A86B), flowing diagonally from top-left to bottom-right
- **Opacity:** Semi-transparent gradient overlay (95% opacity) for enhanced contrast
- **Layout:** Centered card-based form on gradient background

**Components:**
- **Header Section:**
  - Title: "Welcome Back" (white, Typography.title - 20pt, bold)
  - Subtitle: "Sign in to your account" (white, 85% opacity, Typography.body)
  
- **Form Card:**
  - Semi-transparent white background (opacity: 0.95)
  - Rounded corners (12pt radius)
  - Subtle shadow for depth
  - Vertical VStack with 12pt spacing

- **Input Fields:**
  - Username field with placeholder: "jane.doe@example.com"
  - Password field with secure masking and toggle eye icon
  - Light gray background (#F5F5F5) for inputs
  - 8pt corner radius on input fields
  - 12pt padding

- **Action Buttons:**
  - Primary button: "Sign In" (full-width, teal background, white text)
  - Button height: 48pt
  - Secondary link: "New user? Create account"

- **Additional Features:**
  - Biometric sign-in option (Face ID / Touch ID button)
  - Error message display area
  - Loading indicator during authentication

**Dimensions:** 
- Safe area height: Full screen
- Card width: 90% of screen width
- Gradient overlay: Full screen

**User Interactions:**
- Tap username/password fields to edit
- Toggle password visibility with eye icon
- Tap "Sign In" to authenticate
- Tap biometric button for Face ID/Touch ID
- Tap "Create account" link to switch to registration

---

### 2. **Registration Screen**

**Visual Description:**
- **Background:** Same linear gradient as Login (deep blue to teal, diagonal flow)
- **Layout:** Scrollable form for multiple input fields

**Components:**
- **Header Section:**
  - Title: "Create Account" (white, Typography.title - 20pt, bold)
  - Subtitle: "Register to manage your finances" (white, 85% opacity)

- **Form Card (Scrollable VStack):**
  - Semi-transparent white background (opacity: 0.95)
  - Contains multiple input sections with 12pt spacing

- **Input Fields:**
  - Full Name field
  - Email field (with validation)
  - Username field
  - Password field (with strength indicator)
  - Confirm Password field
  - Account type dropdown (Select account type)

- **Password Strength Indicator:**
  - Visual bar showing: Weak → Fair → Good → Strong
  - Color progression: Red → Orange → Yellow → Green
  - Real-time feedback as user types

- **Terms & Conditions:**
  - Checkbox with linked text
  - Links to Terms and Privacy Policy

- **Action Buttons:**
  - Primary: "Create Account" (full-width, teal, 48pt height)
  - Secondary: "Already have account? Sign In"

**User Interactions:**
- Form validation on each field
- Password strength calculation in real-time
- Scrollable form for viewing all fields
- Confirmation password matching validation
- Terms checkbox requirement for enabling button

---

### 3. **Dashboard (Account Summary) Screen**

**Visual Description:**
- **Custom Navbar:** Compact branded navigation bar (48pt + safe area height)
  - Background: Brand primary color (deep blue #003D82)
  - Text: White (#FFFFFF)
  - Safe area integration on notched devices
  
- **Layout:** Vertical scrollable VStack with cards

**Header Elements:**
- **Top Navbar:**
  - Title: "Dashboard" (white, bold, 18pt)
  - Subtitle: "Your Accounts" (white, 75% opacity, 14pt)
  - Profile icon/badge in top-right corner (optional)
  - Left-aligned title, right-aligned profile

- **Welcome Section (below navbar):**
  - Greeting: "Hello, [User Name]! 👋"
  - Current date/time display
  - Background: Light gray (#F8F9FA)

**Account Cards (Vertical Stack):**
- **Card Layout:** Full-width cards with 12pt horizontal padding, 12pt vertical spacing
- **Card Design:**
  - White background (#FFFFFF)
  - 12pt corner radius
  - Shadow: 0pt 2pt 8pt rgba(0,0,0,0.1)
  - Padding: 16pt

- **Card Content (Each Account):**
  - **Top Row:**
    - Account Type: "Savings" or "Checking" (Typography.caption, secondary text color, 12pt)
    - Account Icon: Emoji or system icon (bank, piggy bank, etc.)
  
  - **Second Row:**
    - Account Number: "****9876" (masked, Typography.body, bold, 16pt)
    - Account Status: "Active" badge (green background, 8pt corner radius)
  
  - **Third Row:**
    - Label: "Available Balance"
    - Amount: "$5,240.50" (Typography.title, brand primary color, 20pt, bold)
    - Small note: "Updated today at 2:45 PM" (Typography.caption, muted)
  
  - **Quick Actions Row (Bottom):**
    - Buttons: [View Statement] [Send Money] [More Options]
    - Button style: Light gray background, 8pt corner radius, 10pt height
    - Spacing: 8pt between buttons

- **Card Variations:**
  - Active account: Full opacity, normal shadow
  - Disabled account: Reduced opacity (0.6), grayed out text
  - No accounts state: "No accounts found" message with icon

**Bottom Section:**
- **Floating Action Button (Optional):**
  - Add new account or quick transfer button
  - Floating in bottom-right corner
  - Brand accent color (teal)
  - Icon: Plus (+) or arrow

**User Interactions:**
- Swipe/scroll vertically to view all accounts
- Tap account card to view details (not navigation in current design)
- Tap "View Statement" to navigate to AccountStatementView
- Tap "Send Money" to access transfer options
- Tap profile icon for account settings

**Responsive Design:**
- Adapts to iPhone SE (compact) through iPhone 14 Pro Max (large)
- Safe area insets respected on notched devices
- Horizontal padding: 12pt on all screen sizes

---

### 4. **Recent Transactions Screen**

**Visual Description:**
- **Navigation:** Tab-based access from bottom TabView
- **Layout:** List/VStack of transaction items

**Header Section:**
- Title: "Recent Transactions" (Navigation title)
- Filter button: Date range, transaction type, amount
- Sort options: Newest first, Oldest first, Amount high-to-low

**Transaction List:**
- **Each Transaction Row:**
  - **Left Content:**
    - Transaction icon (e.g., 💸 for sent, 💰 for received)
    - Merchant/Recipient name (Typography.body, 16pt, black)
    - Transaction date (Typography.caption, 12pt, muted)
  
  - **Right Content:**
    - Transaction amount in bold (Typography.body, 16pt)
    - Amount color: Red for debit, Green for credit
    - Transaction type: "(Sent) / (Received)"
  
  - **Background:**
    - Light alternating rows (white and #F8F9FA)
    - Divider line between rows
    - Tappable/highlighted on selection

**Transaction Details (On Tap):**
- Modal or navigation to detail view showing:
  - Full transaction amount
  - Transaction ID
  - Date & time
  - Recipient details
  - Transaction status (Completed, Pending, Failed)
  - Receipt/confirmation number

**Empty State:**
- "No transactions found" message with icon
- Suggestion to perform a transaction

**User Interactions:**
- Scroll to load more transactions
- Tap transaction to view details
- Tap filter to refine results
- Pull-to-refresh to update list

---

### 5. **Account Statement Screen**

**Visual Description:**
- **Layout:** Detailed statement view with date range and download option
- **Navigation:** Accessed from Dashboard "View Statement" button

**Header Section:**
- Title: "[Account Name] Statement" (e.g., "Savings Statement")
- Subtitle: Account number (masked: ****9876)

**Date Range Selector:**
- From date picker and To date picker
- Preset options: "Last 30 days", "Last 90 days", "Last year", "Custom"
- Generate button to load statement

**Statement Content:**
- **Summary Section:**
  - Opening balance: $X,XXX.XX
  - Total deposits: +$X,XXX.XX (green)
  - Total withdrawals: -$X,XXX.XX (red)
  - Closing balance: $X,XXX.XX (bold)

- **Transaction Details:**
  - Table-like layout with columns:
    - Date
    - Description
    - Debit/Credit
    - Balance
  - Alternating row colors for readability

- **Action Buttons:**
  - Primary: "Download PDF" (accent color)
  - Secondary: "Email Statement"
  - Share: "Share via AirDrop / Messages"

**Empty State:**
- "No transactions in this period" if no data

**User Interactions:**
- Select date range
- Tap "Generate" to load statement
- Tap "Download PDF" to save statement locally
- Tap "Email" to send to email address
- Tap "Share" to use system share sheet

---

### 6. **Transfer Within Bank Screen**

**Visual Description:**
- **Layout:** Step-based transfer form (could be multi-step)
- **Navigation:** Accessed from Dashboard or Payments tab

**Header:**
- Title: "Transfer Within Bank"
- Subtitle: "Send money to your other accounts"

**Form Sections:**

1. **From Account Selection:**
   - Dropdown/picker showing available accounts
   - Display balance for selected account
   - Default: Primary account

2. **To Account Selection:**
   - Dropdown/picker showing recipient accounts
   - Filter out "From Account"
   - Quick select from recent recipients

3. **Amount Entry:**
   - Large input field with currency symbol ($)
   - Typography.title size (20pt)
   - Real-time formatting (thousand separators)
   - Error if amount exceeds available balance
   - Validation: Must be > $0

4. **Description/Note (Optional):**
   - Text field for transfer note
   - Placeholder: "Add note (optional)"
   - 100 character limit

5. **Review Section:**
   - Confirmation details before transfer:
     - From: Account name & number
     - To: Recipient account name & number
     - Amount: Large, bold display
     - Timestamp: When transfer will be processed

6. **Action Buttons:**
   - Primary: "Confirm Transfer" (48pt height, accent color)
   - Secondary: "Cancel"

**Success State:**
- Confirmation message with checkmark
- Transaction ID
- "View Receipt" button
- "Done" button returns to dashboard

**User Interactions:**
- Select source account
- Select recipient account
- Enter amount with validation
- Add optional note
- Review confirmation
- Confirm transfer
- View success confirmation

---

### 7. **Transfer to Other Bank Screen**

**Visual Description:**
- Similar to "Transfer Within Bank" but with additional fields
- Requires recipient bank details

**Additional Form Fields:**

1. **Recipient Bank Selection:**
   - Dropdown with major banks
   - Recent/favorite banks for quick selection
   - Search functionality if many banks

2. **Recipient Account Details:**
   - Account holder name (text field)
   - Account number (text field with validation)
   - Routing number / Swift code (text field)
   - Account type: Checking / Savings

3. **Verification:**
   - "Save as beneficiary" checkbox for future transfers
   - Beneficiary nickname (optional)

4. **Transfer Fee Display:**
   - Shows applicable fee ($X.XX or percentage-based)
   - Total amount: Amount + Fee
   - Additional cost warning if applicable

5. **Additional Security:**
   - OTP/2FA verification required
   - Confirmation code sent to registered email/phone

**Success Flow:**
- Transfer initiated message
- Processing timeline: "Will be processed within 1-3 business days"
- Transaction reference number
- Option to save recipient for future transfers

**User Interactions:**
- Select recipient bank
- Enter recipient account details
- Review transfer details with fee
- Confirm with OTP
- View success confirmation

---

## 🎨 Design System Colors

| Color | Hex Code | Usage |
|-------|----------|-------|
| Brand Primary | #003D82 | Navbar, primary buttons, headings |
| Brand Accent | #00A86B | Gradients, secondary buttons, active states |
| Surface | #FFFFFF | Card backgrounds, input fields |
| Background | #F8F9FA | Screen background, input backgrounds |
| Muted | #8B92A0 | Secondary text, disabled states |
| Success | #28A745 | Positive feedback, approved badges |
| Danger | #DC3545 | Errors, negative amounts, warnings |
| Light | #E9ECEF | Dividers, borders |

---

## 🎯 Typography Scale

| Style | Font | Size | Weight |
|-------|------|------|--------|
| Title | -apple-system | 20pt | Bold (700) |
| Headline | -apple-system | 18pt | Bold (700) |
| Body | -apple-system | 16pt | Regular (400) |
| Caption | -apple-system | 12pt | Regular (400) |
| Label | -apple-system | 14pt | Medium (600) |

---

## 📐 Spacing & Dimensions

| Element | Size |
|---------|------|
| Card corner radius | 12pt |
| Input field corner radius | 8pt |
| Button height | 48pt |
| Navbar height | 48pt + safe area |
| Icon size | 24-32pt |
| Standard padding | 16pt |
| Standard spacing | 12pt |
| Horizontal margin | 12pt |

---

## 🔄 Animation & Transitions

- **Screen transitions:** Smooth push/pop with spring animation
- **Button press:** Scale-down effect (0.95x) with 0.2s duration
- **Form validation:** Red text fade-in for errors
- **Success feedback:** Checkmark animation with scale effect
- **Loading indicators:** Circular progress spinner (brand accent color)

---

## 📱 Device Support

The app is designed to work seamlessly across:
- ✅ iPhone SE (3rd gen) - 375pt width
- ✅ iPhone 14 - 390pt width
- ✅ iPhone 14 Plus - 430pt width
- ✅ iPhone 14 Pro - 390pt width
- ✅ iPhone 14 Pro Max - 430pt width
- ✅ iPad (adaptive layout ready)

All screens respect:
- Safe area insets
- Notch/Dynamic Island
- Bottom safe area (home indicator)

---

## 🎬 User Flow

```
Splash Screen
     ↓
Login/Registration
     ↓
Dashboard (Account Summary)
     ├── View Statement → Account Statement
     ├── Send Money → Transfer Options
     │   ├── Within Bank Transfer
     │   └── Other Bank Transfer
     └── Recent Transactions → Transaction Detail
```

---

## 💡 Key Design Principles

1. **Consistency:** All screens follow the design system colors, typography, and spacing
2. **Clarity:** Card-based layouts with clear visual hierarchy
3. **Safety:** Confirmation flows for sensitive operations (transfers, payments)
4. **Accessibility:** High contrast ratios, readable font sizes, clear touch targets (48pt minimum)
5. **Feedback:** Clear loading states, error messages, and success confirmations
6. **Performance:** Optimized rendering with efficient view hierarchies

---

## 📸 How to Capture Actual Screenshots

To capture real screenshots from the app running in Simulator:

### Method 1: Xcode Simulator
```bash
# Run app in simulator
xcrun simctl launch booted com.yourcompany.MobileBankingApp

# Take screenshot (Cmd + S in Simulator)
# Saves to Desktop by default
```

### Method 2: Command Line
```bash
# Capture screenshot
xcrun simctl io booted screenshot ~/Desktop/screenshot.png
```

### Method 3: Quick Actions
1. Run app in Simulator
2. Press `Cmd + S` to capture screenshot
3. Screenshot saves to Desktop

---

## 🎨 Screenshot Placeholders for Presentation

For recruitment portfolio presentation, use these placeholder URLs in the meantime:

| Screen | Placeholder |
|--------|-------------|
| Login | https://via.placeholder.com/375x812?text=Login+Screen |
| Registration | https://via.placeholder.com/375x812?text=Registration+Screen |
| Dashboard | https://via.placeholder.com/375x812?text=Dashboard |
| Transactions | https://via.placeholder.com/375x812?text=Transactions |
| Statement | https://via.placeholder.com/375x812?text=Statement |
| Transfer | https://via.placeholder.com/375x812?text=Transfer |

---

**Generated:** November 2025  
**App Version:** 1.0.0  
**Swift Version:** 5.9+  
**iOS Target:** 15.0+

For updated screenshots, run the app in iOS Simulator and use Cmd+S to capture.
