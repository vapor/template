// swift-tools-version:6.4
import PackageDescription

let package = Package(
    name: "{{name}}",
    platforms: [
        .macOS(.v27)
    ],
    dependencies: [
        // 💧 A server-side Swift web framework.
        .package(url: "https://github.com/vapor/vapor.git", from: "5.0.0-beta.5"),
        // 📝 Customizable logging to the console.
        .package(url: "https://github.com/vapor/console-kit.git", from: "5.0.0-beta"),
        // 📖 API package for reading configuration.
        .package(url: "https://github.com/apple/swift-configuration.git", from: "1.2.2"),{{#leaf}}
        // 🍃 Leaf templates for Vapor.
        .package(url: "https://github.com/vapor/leaf.git", from: "5.0.0-beta.1"),{{/leaf}}{{#fluent}}
        // 🗄 An ORM for SQL and NoSQL databases.
        .package(url: "https://github.com/vapor/fluent-kit.git", from: "1.56.0"),
        // {{fluent.db.emoji}} Fluent driver for {{fluent.db.module}}.
        .package(url: "https://github.com/vapor/fluent-{{fluent.db.url}}-driver.git", from: "{{fluent.db.version}}"),{{/fluent}}
    ],
    targets: [
        .executableTarget(
            name: "{{name}}",
            dependencies: [
                .product(name: "Configuration", package: "swift-configuration"),{{#leaf}}
                .product(name: "Leaf", package: "leaf"),{{/leaf}}{{#fluent}}
                .product(name: "FluentKit", package: "fluent-kit"),
                .product(name: "Fluent{{fluent.db.module}}Driver", package: "fluent-{{fluent.db.url}}-driver"),{{/fluent}}
                .product(name: "Vapor", package: "vapor"),
                .product(name: "ConsoleLogger", package: "console-kit"),
            ],
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "{{name}}Tests",
            dependencies: [
                .target(name: "{{name}}"),
                .product(name: "VaporTesting", package: "vapor"),
            ],
            swiftSettings: swiftSettings
        ),
    ]
)

var swiftSettings: [SwiftSetting] {
    [
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .enableUpcomingFeature("InferIsolatedConformances"),
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        .enableExperimentalFeature("SuppressedAssociatedTypesWithDefaults"),
    ]
}
