import Testing
@testable import ImageGrid

@Suite("ImageGridStyle Tests")
struct ImageGridStyleTests {

	@Test("Default style has expected values")
	func defaultStyle() {
		let style = ImageGridStyle.default

		#expect(style.columns == 2)
		#expect(style.gridSpacing == 20)
		#expect(style.itemSpacing == 16)
		#expect(style.aspectRatio == 1)
		#expect(style.cornerRadius == 16)
		#expect(style.shadow == nil)
		#expect(style.border == nil)
	}

	@Test("Custom style preserves values")
	func customStyle() {
		let style = ImageGridStyle(
			columns: 3,
			gridSpacing: 10,
			itemSpacing: 8,
			aspectRatio: 3.0 / 4.0,
			cornerRadius: 24
		)

		#expect(style.columns == 3)
		#expect(style.gridSpacing == 10)
		#expect(style.itemSpacing == 8)
		#expect(style.aspectRatio == 0.75)
		#expect(style.cornerRadius == 24)
	}

	@Test("Shadow initializer defaults")
	func shadowDefaults() {
		let shadow = ImageGridStyle.Shadow()

		#expect(shadow.radius == 4)
		#expect(shadow.x == 0)
		#expect(shadow.y == 2)
	}

	@Test("Border initializer defaults")
	func borderDefaults() {
		let border = ImageGridStyle.Border(color: .red)

		#expect(border.width == 1)
	}
}
