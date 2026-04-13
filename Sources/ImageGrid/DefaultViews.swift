import SwiftUI

public struct DefaultPlaceholder: View {
	public init() {}

	public var body: some View {
		ProgressView()
	}
}

public struct DefaultErrorView: View {
	public init() {}

	public var body: some View {
		Image(systemName: "exclamationmark.triangle.fill")
			.foregroundStyle(.secondary)
	}
}
