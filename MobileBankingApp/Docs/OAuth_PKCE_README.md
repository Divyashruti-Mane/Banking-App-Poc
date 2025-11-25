OAuth + PKCE integration (mock)

What I implemented:

- `OAuthManager` provides:
  - PKCE helpers: `generateCodeVerifier()` and `codeChallenge(for:)`.
  - `startAuthSession(authURL:callbackScheme:tokenExchange:completion:)` which uses `ASWebAuthenticationSession` to perform a real PKCE authorization flow if you configure an authorization URL and token exchange closure.
  - `startMockLogin(username:completion:)` which issues ephemeral tokens when no backend exists (useful for development).

- `AuthManager` no longer stores raw passwords. It stores a small registration flag in Keychain and uses `SecureStorage` to store token blobs (access/refresh/expiresAt).

- `AuthViewModel` now uses the mock OAuth flow to obtain tokens on register/login and stores tokens via `AuthManager`.

How to enable a real OAuth server:

1. Implement a real `authURL` that contains necessary query parameters (client_id, redirect_uri, response_type=code, scope, state, code_challenge).
2. Provide a `tokenExchange` closure to `startAuthSession(...)` which posts the `code` to your token endpoint and parses the returned tokens into `OAuthTokens`.
3. Ensure your app has a URL scheme (e.g., myapp://oauth/callback) registered in the Info.plist and use that scheme as the `callbackScheme` parameter.

Notes:
- The mock flow is intentionally simple for demo/dev without a backend. In production you must use a real OAuth provider and a secure token endpoint.
- `ASWebAuthenticationSession` requires a presentation context provider which is implemented in `OAuthManager` as `PresentationContextProvider`.

If you want, I can also:
- Wire `AccountSummaryView` and transactions to use `AuthManager.retrieveTokens(for:)` and call `APIClient` endpoints with bearer tokens when a real backend exists.
- Add unit tests covering token storage and PKCE utils.
