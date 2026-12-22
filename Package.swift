// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "SkyCast",

    platforms: [
        .macOS(.v13)
    ],

    products: [
        .executable(
            name: "skycast",
            targets: ["SkyCastCLI"]
        )
    ],

    targets: [
        .target(
            name: "SkyCastCore"
        ),

        .executableTarget(
            name: "SkyCastCLI",
            dependencies: ["SkyCastCore"]
        ),

        .testTarget(
            name: "SkyCastCoreTests",
            dependencies: ["SkyCastCore"]
        )
    ]
)