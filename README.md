# fermium-api

FermiumAPI is a small local HTTP API and MCP server layer for Fermium apps, built on Hummingbird and the MCP Swift SDK. It lives in its own package so apps that only use [fermium-kit](https://github.com/Fermium/fermium-kit) do not have to fetch NIO, Hummingbird or the MCP SDK.

## Adding it to an app

Depend on both packages:

```swift
dependencies: [
    .package(url: "https://github.com/Fermium/fermium-kit", .upToNextMinor(from: "0.4.0")),
    .package(url: "https://github.com/Fermium/fermium-api", from: "0.1.0"),
],
targets: [
    .executableTarget(name: "MyApp", dependencies: [
        .product(name: "FermiumCore", package: "fermium-kit"),
        .product(name: "FermiumAPI", package: "fermium-api"),
    ]),
]
```

Requires macOS 15 and Swift 6.1.

## License

MIT, see LICENSE.
