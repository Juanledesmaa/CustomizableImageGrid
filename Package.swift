// swift-tools-version: 5.10

import PackageDescription

let package = Package(
	name: "ImageGrid",
	platforms: [
		.iOS(.v17),
		.macOS(.v14)
	],
	products: [
		.library(
			name: "ImageGrid",
			targets: ["ImageGrid"]
		),
	],
	targets: [
		.target(
			name: "ImageGrid"
		),
		.testTarget(
			name: "ImageGridTests",
			dependencies: ["ImageGrid"]
		),
	]
)
