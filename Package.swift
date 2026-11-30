// swift-tools-version: 6.1
import PackageDescription

let package = Package(
    name: "fermium-api",
    platforms: [.macOS(.v15)],
    products: [
        .library(name: "FermiumAPI", targets: ["FermiumAPI"]),
    ],
    dependencies: [
        .package(url: "https://github.com/Fermium/fermium-kit", .upToNextMinor(from: "0.4.0")),
        .package(url: "https://github.com/hummingbird-project/hummingbird.git", from: "2.28.0"),
        .package(url: "https://github.com/apple/swift-http-types.git", from: "1.3.0"),
        .package(url: "https://github.com/apple/swift-log.git", from: "1.6.0"),
        .package(url: "https://github.com/modelcontextprotocol/swift-sdk.git", from: "0.12.1"),
    ],
    targets: [
        .target(name: "FermiumAPI", dependencies: [
            .product(name: "FermiumCore", package: "fermium-kit"),
            .product(name: "Hummingbird", package: "hummingbird"),
            .product(name: "HTTPTypes", package: "swift-http-types"),
            .product(name: "Logging", package: "swift-log"),
            .product(name: "MCP", package: "swift-sdk"),
        ]),
        .testTarget(name: "FermiumAPITests", dependencies: ["FermiumAPI"], resources: [.copy("Fixtures")]),
    ],
    swiftLanguageModes: [.v6]
)
