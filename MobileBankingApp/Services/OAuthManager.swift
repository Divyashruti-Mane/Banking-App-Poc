//
//  OAuthManager.swift
//  MobileBankingApp
//
//  Created by Capgemini on 23/11/2025.
//

import Foundation
import CryptoKit
import AuthenticationServices
import UIKit

struct OAuthTokens: Codable {
	let accessToken: String
	let refreshToken: String
	let expiresAt: Date
}

/// Simple OAuth manager with PKCE helpers and a mock auth flow when no backend is available.
class OAuthManager {
	static let shared = OAuthManager()
	private init() {}

	// MARK: - PKCE helpers
	func generateCodeVerifier() -> String {
		let data = Data((0..<32).map { _ in UInt8.random(in: 0...255) })
		return data.base64EncodedString()
			.replacingOccurrences(of: "+", with: "-")
			.replacingOccurrences(of: "=", with: "")
			.replacingOccurrences(of: "/", with: "_")
	}

	func codeChallenge(for verifier: String) -> String {
		let data = Data(verifier.utf8)
		let hashed = SHA256.hash(data: data)
		let challenge = Data(hashed).base64EncodedString()
			.replacingOccurrences(of: "+", with: "-")
			.replacingOccurrences(of: "=", with: "")
			.replacingOccurrences(of: "/", with: "_")
		return challenge
	}

	// MARK: - Mock auth flow (no backend)
	/// Starts a mock OAuth login. This simulates the PKCE flow and issues ephemeral tokens.
	/// In a real deployment you would use ASWebAuthenticationSession to open the authorization
	/// endpoint and exchange the code at the token endpoint. Here we emulate that behavior.
	func startMockLogin(username: String?, completion: @escaping (Result<OAuthTokens, Error>) -> Void) {
		// Simulate network latency and token issuance
		DispatchQueue.global().asyncAfter(deadline: .now() + 0.6) {
			let access = UUID().uuidString.replacingOccurrences(of: "-", with: "")
			let refresh = UUID().uuidString.replacingOccurrences(of: "-", with: "")
			let tokens = OAuthTokens(accessToken: "at_\(access)", refreshToken: "rt_\(refresh)", expiresAt: Date().addingTimeInterval(60*60))

			// Persist tokens via AuthManager
			if let user = username, !user.isEmpty {
				AuthManager.shared.saveTokens(username: user, tokens: tokens)
			}

			DispatchQueue.main.async {
				completion(.success(tokens))
			}
		}
	}

	// MARK: - ASWebAuthenticationSession flow (requires a real OAuth server)
	/// Performs a PKCE-enabled authorization flow using ASWebAuthenticationSession.
	/// - Parameters:
	///   - authURL: the authorization URL of the identity provider (includes client_id, redirect_uri, response_type=code, scope, state, code_challenge, etc.)
	///   - callbackScheme: the custom URL scheme registered by the app for the redirect URI
	///   - tokenExchange: closure to exchange the auth code for tokens on your token endpoint. If nil, this method will return the authorization code.
	func startAuthSession(authURL: URL, callbackScheme: String, tokenExchange: ((String, @escaping (Result<OAuthTokens, Error>) -> Void) -> Void)? = nil, completion: @escaping (Result<OAuthTokens, Error>) -> Void) {
		let session = ASWebAuthenticationSession(url: authURL, callbackURLScheme: callbackScheme) { callbackURL, error in
			if let error = error {
				completion(.failure(error))
				return
			}
			guard let callbackURL = callbackURL, let components = URLComponents(url: callbackURL, resolvingAgainstBaseURL: false) else {
				completion(.failure(NSError(domain: "OAuth", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid callback URL"])))
				return
			}

			if let code = components.queryItems?.first(where: { $0.name == "code" })?.value {
				// If a token exchange closure is provided, call it to exchange code for tokens
				if let exchange = tokenExchange {
					exchange(code) { result in
						switch result {
						case .success(let tokens):
							completion(.success(tokens))
						case .failure(let err):
							completion(.failure(err))
						}
					}
				} else {
					// No token exchange provided — return an ephemeral token structure with code as accessToken
					let tokens = OAuthTokens(accessToken: "code_\(code)", refreshToken: "", expiresAt: Date().addingTimeInterval(60*5))
					completion(.success(tokens))
				}
			} else if let errorDesc = components.queryItems?.first(where: { $0.name == "error_description" })?.value {
				completion(.failure(NSError(domain: "OAuth", code: -1, userInfo: [NSLocalizedDescriptionKey: errorDesc])))
			} else {
				completion(.failure(NSError(domain: "OAuth", code: -1, userInfo: [NSLocalizedDescriptionKey: "Authorization failed"])))
			}
		}
		session.presentationContextProvider = PresentationContextProvider.shared
		session.start()
	}
}

// Helper to provide a presentation anchor for ASWebAuthenticationSession
class PresentationContextProvider: NSObject, ASWebAuthenticationPresentationContextProviding {
	static let shared = PresentationContextProvider()
	func presentationAnchor(for session: ASWebAuthenticationSession) -> ASPresentationAnchor {
		#if targetEnvironment(macCatalyst)
		return UIApplication.shared.windows.first { $0.isKeyWindow } ?? ASPresentationAnchor()
		#else
		// iOS 13+ compatible way to find key window
		if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
		   let window = windowScene.windows.first(where: { $0.isKeyWindow }) {
			return window
		}
		return ASPresentationAnchor()
		#endif
	}
}
