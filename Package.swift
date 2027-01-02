// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "iso-639",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "ISO 639", targets: ["ISO 639"])
    ],
    traits: [
        .trait(name: "Coder", description: "The codes as coder's Textual, which states their text for every format")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/coder", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-publications", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/standard-library-extensions",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ascii",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "ISO 639",
            dependencies: [
                .product(name: "ISO", package: "iso-publications"),
                .product(
                    name: "Standard Library Extensions",
                    package: "standard-library-extensions"
                ),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["Coder"])),
            ]
        ),
        .testTarget(
            name: "ISO 639 Tests",
            dependencies: [
                .target(name: "ISO 639"),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["Coder"])),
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
