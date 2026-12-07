// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MarkdownView",
    platforms: [
        .macOS(.v26),
        .iOS(.v26),
        .tvOS(.v26),
        .watchOS(.v26),
        .visionOS(.v1),
    ],
    products: [
        .library(name: "MarkdownView", targets: ["MarkdownView"]),
    ],
    traits: [
        "LaTeX",
        .default(enabledTraits: []),
    ],
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-markdown.git", from: "0.8.0"),
        .package(url: "https://github.com/mgriebling/SwiftMath.git", from: "1.7.3"),
        // Fork until tap locations land upstream.
        .package(url: "https://github.com/felfoldy/RichText.git", branch: "swiftpy/tap-location"),
    ],
    targets: [
        .target(
            name: "MarkdownView",
            dependencies: [
                .product(
                    name: "Markdown",
                    package: "swift-markdown"
                ),
                .product(
                    name: "SwiftMath",
                    package: "SwiftMath",
                    condition: .when(platforms: [.iOS, .macOS], traits: ["LaTeX"])
                ),
                .product(
                    name: "RichText",
                    package: "RichText",
                    condition: .when(platforms: [.iOS, .macOS, .visionOS])
                ),
            ],
            swiftSettings: [
                .define(
                    "ENABLE_MATH_RENDERING",
                    .when(platforms: [.iOS, .macOS], traits: ["LaTeX"])
                ),
            ]
        ),
        .testTarget(
            name: "MarkdownViewTests",
            dependencies: [
                "MarkdownView",
                .product(
                    name: "Markdown",
                    package: "swift-markdown"
                ),
                .product(
                    name: "RichText",
                    package: "RichText",
                    condition: .when(platforms: [.iOS, .macOS, .visionOS])
                ),
            ],
            path: "Tests/MarkdownViewTests",
            swiftSettings: [
                .define(
                    "ENABLE_MATH_RENDERING",
                    .when(platforms: [.iOS, .macOS], traits: ["LaTeX"])
                ),
            ]
        ),
    ]
)
