// NetworkRequestHandlerDemoView.swift
import SwiftUI

struct NetworkRequestHandlerDemoView: View {
	@State private var hasNetwork: Bool = true
	@State private var token: String = "abc123"
	@State private var isPayloadValid: Bool = true
	@State private var isCached: Bool = false

	private let factory = NetworkRequestHandlerFactory()

	var body: some View {
		
	}

	private func runChain() {
		let request = HTTPRequest(
			hasNetwork: hasNetwork,
			token: token.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? nil : token,
			isPayloadValid: isPayloadValid,
			isCached: isCached
		)
		let handler = factory.make()
		handler.handle(request: request)
	}
}
