// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "SwiftUI-Utilities",
    platforms: [.iOS(.v17), .macOS(.v14), .macCatalyst(.v17)],
    products: [
        .library(name: "SwiftUI-Utilities", targets: ["SwiftUI-Utilities"])
    ],
    dependencies: [
        .package(url: "https://github.com/SattamAltwaim/FileImporters.git", branch: "main")
    ],
    targets: [
        .target(
            name: "SwiftUI-Utilities",
            dependencies: [.product(name: "FileImporters", package: "FileImporters")],
            resources: [.process("Colors/ColorAssets.xcassets")]
        ),
        .testTarget(name: "SwiftUI-UtilitiesTests", dependencies: ["SwiftUI-Utilities"])
    ]
)
