// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "loader",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "Loader",
            targets: ["Loader"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/string",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ownership",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ascii",
            branch: "main"
        ),

    ],
    targets: [
        .target(
            name: "Loader",
            dependencies: [
                .product(name: "Standard Library Extensions Span", package: "standard-library-extensions"),
                .product(name: "String", package: "string"),
                .product(name: "String Standard Library Integration", package: "string"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "ASCII", package: "ascii"),

            ],
            path: "Sources/Loader"
        ),
        .testTarget(
            name: "Loader Tests",
            dependencies: [
                .target(name: "Loader"),
                .product(name: "String", package: "string"),
                .product(name: "String Standard Library Integration", package: "string"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
