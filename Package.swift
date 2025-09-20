// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SwiftUI-Utilities",
    platforms: [.iOS(.v17), .macOS(.v14), .macCatalyst(.v17)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(name: "SwiftUI-Utilities", targets: ["SwiftUI-Utilities"]),
    ],
    dependencies: [
        .package(url: "https://github.com/SattamAltwaim/FileImporters.git", branch: "main")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "SwiftUI-Utilities",
            dependencies: [.product(name: "FileImporters", package: "FileImporters")],
            resources: [.process("Colors/ColorAssets.xcassets")]
        )
    ]
)
