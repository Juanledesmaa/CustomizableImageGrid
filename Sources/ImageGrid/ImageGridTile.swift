import SwiftUI

public struct ImageGridTile<Placeholder: View, ErrorContent: View>: View {
	private let url: URL?
	private let placeholder: () -> Placeholder
	private let errorContent: () -> ErrorContent

	@Environment(\.imageGridStyle) private var style

	public init(
		url: URL?,
		@ViewBuilder placeholder: @escaping () -> Placeholder,
		@ViewBuilder errorContent: @escaping () -> ErrorContent
	) {
		self.url = url
		self.placeholder = placeholder
		self.errorContent = errorContent
	}

	public var body: some View {
		RoundedRectangle(cornerRadius: style.cornerRadius)
			.fill(style.placeholderColor)
			.aspectRatio(style.aspectRatio, contentMode: .fit)
			.overlay {
				AsyncImage(url: url) { phase in
					switch phase {
						case .empty:
							placeholder()
						case .success(let image):
							image
								.resizable()
								.scaledToFill()
						case .failure:
							errorContent()
						@unknown default:
							placeholder()
					}
				}
				.frame(maxWidth: .infinity, maxHeight: .infinity)
			}
			.clipShape(RoundedRectangle(cornerRadius: style.cornerRadius))
			.modifier(OptionalBorder(border: style.border, cornerRadius: style.cornerRadius))
			.modifier(OptionalShadow(shadow: style.shadow))
	}
}

extension ImageGridTile where Placeholder == DefaultPlaceholder, ErrorContent == DefaultErrorView {
	public init(url: URL?) {
		self.url = url
		self.placeholder = { DefaultPlaceholder() }
		self.errorContent = { DefaultErrorView() }
	}
}

private struct OptionalBorder: ViewModifier {
	let border: ImageGridStyle.Border?
	let cornerRadius: CGFloat

	func body(content: Content) -> some View {
		if let border {
			content.overlay {
				RoundedRectangle(cornerRadius: cornerRadius)
					.strokeBorder(border.color, lineWidth: border.width)
			}
		} else {
			content
		}
	}
}

private struct OptionalShadow: ViewModifier {
	let shadow: ImageGridStyle.Shadow?

	func body(content: Content) -> some View {
		if let shadow {
			content.shadow(
				color: shadow.color,
				radius: shadow.radius,
				x: shadow.x,
				y: shadow.y
			)
		} else {
			content
		}
	}
}
