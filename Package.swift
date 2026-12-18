// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AppFoundations",
    platforms: [
        .macOS(.v13),
        .iOS(.v16),
        .tvOS(.v16),
    ],
    products: [
        .library(
            name: "AppFoundations",
            targets: ["AppFoundations"]),
    ],
    targets: [
        .target(
            name: "AppFoundations",
            dependencies: [],
            swiftSettings: [
                // Library evolution, so frameworks that build with it (BUILD_LIBRARY_FOR_DISTRIBUTION) can import this
                // without a warning. SwiftPM accepts unsafe flags in a dependency required by version from tools 6.2.
                .unsafeFlags(["-enable-library-evolution"]),
            ]),
        .testTarget(
            name: "AppFoundationsTests",
            dependencies: ["AppFoundations"]),
    ],
    swiftLanguageModes: [.v5]
)
