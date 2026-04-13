import SwiftUI

public struct ImageGridView<Item: Identifiable, Label: View, Placeholder: View, ErrorContent: View>: View {
	private let items: [Item]
	private let imageURL: (Item) -> URL?
	private let label: ((Item) -> Label)?
	private let placeholder: () -> Placeholder
	private let errorContent: () -> ErrorContent
	private var onTap: ((Item) -> Void)?
	private var onRefresh: (() async -> Void)?

	@Environment(\.imageGridStyle) private var style

	public var body: some View {
		let gridItems = Array(
			repeating: GridItem(.flexible(), spacing: style.itemSpacing),
			count: style.columns
		)

		ScrollView {
			LazyVGrid(columns: gridItems, spacing: style.gridSpacing) {
				ForEach(items) { item in
					tileView(for: item)
				}
			}
			.padding(.horizontal)
		}
		.modifier(RefreshableModifier(action: onRefresh))
	}

	@ViewBuilder
	private func tileView(for item: Item) -> some View {
		let tile = VStack(spacing: 8) {
			ImageGridTile(
				url: imageURL(item),
				placeholder: placeholder,
				errorContent: errorContent
			)

			if let label {
				label(item)
			}
		}
		.contentShape(Rectangle())

		if let onTap {
			Button { onTap(item) } label: { tile }
				.buttonStyle(.plain)
		} else {
			tile
		}
	}
}

// MARK: - Minimal initializer (closure URL, no label)

extension ImageGridView where Label == EmptyView, Placeholder == DefaultPlaceholder, ErrorContent == DefaultErrorView {
	public init(
		_ items: [Item],
		imageURL: @escaping (Item) -> URL?
	) {
		self.items = items
		self.imageURL = imageURL
		self.label = nil
		self.placeholder = { DefaultPlaceholder() }
		self.errorContent = { DefaultErrorView() }
	}
}

// MARK: - Closure URL + label

extension ImageGridView where Placeholder == DefaultPlaceholder, ErrorContent == DefaultErrorView {
	public init(
		_ items: [Item],
		imageURL: @escaping (Item) -> URL?,
		@ViewBuilder label: @escaping (Item) -> Label
	) {
		self.items = items
		self.imageURL = imageURL
		self.label = label
		self.placeholder = { DefaultPlaceholder() }
		self.errorContent = { DefaultErrorView() }
	}
}

// MARK: - String KeyPath + label

extension ImageGridView where Placeholder == DefaultPlaceholder, ErrorContent == DefaultErrorView {
	public init(
		_ items: [Item],
		imageURL keyPath: KeyPath<Item, String>,
		@ViewBuilder label: @escaping (Item) -> Label
	) {
		self.items = items
		self.imageURL = { URL(string: $0[keyPath: keyPath]) }
		self.label = label
		self.placeholder = { DefaultPlaceholder() }
		self.errorContent = { DefaultErrorView() }
	}
}

// MARK: - String KeyPath, no label

extension ImageGridView where Label == EmptyView, Placeholder == DefaultPlaceholder, ErrorContent == DefaultErrorView {
	public init(
		_ items: [Item],
		imageURL keyPath: KeyPath<Item, String>
	) {
		self.items = items
		self.imageURL = { URL(string: $0[keyPath: keyPath]) }
		self.label = nil
		self.placeholder = { DefaultPlaceholder() }
		self.errorContent = { DefaultErrorView() }
	}
}

// MARK: - Full control initializer

extension ImageGridView {
	public init(
		_ items: [Item],
		imageURL: @escaping (Item) -> URL?,
		@ViewBuilder label: @escaping (Item) -> Label,
		@ViewBuilder placeholder: @escaping () -> Placeholder,
		@ViewBuilder errorContent: @escaping () -> ErrorContent
	) {
		self.items = items
		self.imageURL = imageURL
		self.label = label
		self.placeholder = placeholder
		self.errorContent = errorContent
	}
}

// MARK: - Behavior modifiers

extension ImageGridView {
	public func onImageGridTap(_ action: @escaping (Item) -> Void) -> ImageGridView {
		var copy = self
		copy.onTap = action
		return copy
	}

	public func imageGridRefreshable(_ action: @escaping () async -> Void) -> ImageGridView {
		var copy = self
		copy.onRefresh = action
		return copy
	}
}

// MARK: - Refreshable modifier

private struct RefreshableModifier: ViewModifier {
	let action: (() async -> Void)?

	func body(content: Content) -> some View {
		if let action {
			content.refreshable { await action() }
		} else {
			content
		}
	}
}
