// swift-tools-version: 6.1
import PackageDescription

let swiftSettings: [SwiftSetting] = [
    .enableUpcomingFeature("ExistentialAny")
]

let package = Package(
    name: "elementary",
    platforms: [
        .macOS(.v14),
        .iOS(.v15),
        .tvOS(.v17),
        .watchOS(.v10),
    ],
    products: [
        .library(
            name: "Elementary",
            targets: ["Elementary"]
        )
    ],
    targets: [
        .target(
            name: "Elementary",
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "ElementaryTests",
            dependencies: ["Elementary"],
            swiftSettings: swiftSettings
        ),
        // Codegen smoke test for Embedded: an executable actually exercises `render()`
        // so the byte-buffer rendering path is specialized/emitted (not just type-checked).
        .executableTarget(
            name: "EmbeddedRenderCheck",
            dependencies: ["Elementary"],
            swiftSettings: swiftSettings
        ),
    ]
)
