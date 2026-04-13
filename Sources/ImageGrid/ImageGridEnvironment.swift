import SwiftUI

private struct ImageGridStyleKey: EnvironmentKey {
	static let defaultValue = ImageGridStyle.default
}

extension EnvironmentValues {
	public var imageGridStyle: ImageGridStyle {
		get { self[ImageGridStyleKey.self] }
		set { self[ImageGridStyleKey.self] = newValue }
	}
}

extension View {
	public func imageGridStyle(_ style: ImageGridStyle) -> some View {
		environment(\.imageGridStyle, style)
	}

	public func imageGridColumns(_ count: Int) -> some View {
		transformEnvironment(\.imageGridStyle) { $0.columns = count }
	}

	public func imageGridSpacing(grid: CGFloat? = nil, item: CGFloat? = nil) -> some View {
		transformEnvironment(\.imageGridStyle) { style in
			if let grid { style.gridSpacing = grid }
			if let item { style.itemSpacing = item }
		}
	}

	public func imageGridAspectRatio(_ ratio: CGFloat) -> some View {
		transformEnvironment(\.imageGridStyle) { $0.aspectRatio = ratio }
	}

	public func imageGridCornerRadius(_ radius: CGFloat) -> some View {
		transformEnvironment(\.imageGridStyle) { $0.cornerRadius = radius }
	}

	public func imageGridPlaceholderColor(_ color: Color) -> some View {
		transformEnvironment(\.imageGridStyle) { $0.placeholderColor = color }
	}

	public func imageGridShadow(
		color: Color = .black.opacity(0.2),
		radius: CGFloat = 4,
		x: CGFloat = 0,
		y: CGFloat = 2
	) -> some View {
		transformEnvironment(\.imageGridStyle) {
			$0.shadow = .init(color: color, radius: radius, x: x, y: y)
		}
	}

	public func imageGridBorder(color: Color, width: CGFloat = 1) -> some View {
		transformEnvironment(\.imageGridStyle) {
			$0.border = .init(color: color, width: width)
		}
	}
}
