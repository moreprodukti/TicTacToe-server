// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "TicTacToe",
    platforms: [
        .macOS(.v13),
    ],
    dependencies: [
        // 💧 A server-side Swift web framework.
        .package(url: "https://github.com/vapor/vapor.git", from: "4.115.0"),
        // 🔵 Non-blocking, event-driven networking for Swift. Used for custom executors
        .package(url: "https://github.com/apple/swift-nio.git", from: "2.65.0"),
        // 🏗️ Dependency Injection
        .package(url: "https://github.com/Swinject/Swinject.git", from: "2.8.0"),
    ],
    targets: [
        // MARK: - Domain Layer

        .target(
            name: "Domain",
            dependencies: [],
            path: "Sources/Domain",
            swiftSettings: swiftSettings
        ),

        // MARK: - DataSource Layer

        .target(
            name: "DataSource",
            dependencies: [
                "Domain",
            ],
            path: "Sources/DataSource",
            swiftSettings: swiftSettings
        ),

        // MARK: - Web Layer

        .target(
            name: "Web",
            dependencies: [
                "Domain",
                .product(name: "Vapor", package: "vapor"),
            ],
            path: "Sources/Web",
            swiftSettings: swiftSettings
        ),

        // MARK: - DI Layer

        .target(
            name: "DI",
            dependencies: [
                "Domain",
                "DataSource",
                "Web",
                .product(name: "Swinject", package: "Swinject"),
            ],
            path: "Sources/DI",
            swiftSettings: swiftSettings
        ),

        .executableTarget(
            name: "App",
            dependencies: [
                "Domain",
                "DataSource",
                "Web",
                "DI",
                .product(name: "Vapor", package: "vapor"),
                .product(name: "NIOCore", package: "swift-nio"),
                .product(name: "NIOPosix", package: "swift-nio"),
                .product(name: "Swinject", package: "Swinject"),
            ],
            path: "Sources/App",
            swiftSettings: swiftSettings
        ),
    ]
)

var swiftSettings: [SwiftSetting] { [
    .enableUpcomingFeature("ExistentialAny"),
    .swiftLanguageMode(.v6),
] }
