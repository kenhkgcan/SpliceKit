// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "parakeet-transcriber",
    platforms: [.macOS(.v14)],
    dependencies: [
        .package(
            url: "https://github.com/FluidInference/FluidAudio.git",
            exact: "0.15.8",
            traits: []
        ),
    ],
    targets: [
        .executableTarget(
            name: "parakeet-transcriber",
            dependencies: [
                .product(
                    name: "FluidAudio",
                    package: "FluidAudio"
                ),
            ],
            path: "Sources"
        ),
    ],
    swiftLanguageModes: [.v5]
)
