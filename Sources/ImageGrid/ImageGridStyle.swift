import SwiftUI

public struct ImageGridStyle: Sendable, Equatable {
	public var columns: Int
	public var gridSpacing: CGFloat
	public var itemSpacing: CGFloat
	public var aspectRatio: CGFloat
	public var cornerRadius: CGFloat
	public var placeholderColor: Color
	public var shadow: Shadow?
	public var border: Border?

	public init(
		columns: Int = 2,
		gridSpacing: CGFloat = 20,
		itemSpacing: CGFloat = 16,
		aspectRatio: CGFloat = 1,
		cornerRadius: CGFloat = 16,
		placeholderColor: Color = Color.gray.opacity(0.1),
		shadow: Shadow? = nil,
		border: Border? = nil
	) {
		self.columns = columns
		self.gridSpacing = gridSpacing
		self.itemSpacing = itemSpacing
		self.aspectRatio = aspectRatio
		self.cornerRadius = cornerRadius
		self.placeholderColor = placeholderColor
		self.shadow = shadow
		self.border = border
	}

	public static let `default` = ImageGridStyle()
}

extension ImageGridStyle {
	public struct Shadow: Sendable, Equatable {
		public var color: Color
		public var radius: CGFloat
		public var x: CGFloat
		public var y: CGFloat

		public init(
			color: Color = .black.opacity(0.2),
			radius: CGFloat = 4,
			x: CGFloat = 0,
			y: CGFloat = 2
		) {
			self.color = color
			self.radius = radius
			self.x = x
			self.y = y
		}
	}

	public struct Border: Sendable, Equatable {
		public var color: Color
		public var width: CGFloat

		public init(color: Color, width: CGFloat = 1) {
			self.color = color
			self.width = width
		}
	}
}
