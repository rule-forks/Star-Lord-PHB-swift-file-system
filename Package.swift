// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "swift-file-system",
    platforms: [.macOS("27.0"), .iOS("27.0"), .watchOS("27.0"), .tvOS("27.0"), .visionOS("27.0")],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "SwiftAsyncFileSystem",
            targets: ["SwiftAsyncFileSystem"]
        ),
        .library(
            name: "SwiftFileSystem",
            targets: ["SwiftFileSystem"]
        ),
        .library(
            name: "FileSystemCore",
            targets: ["FileSystemCore"]
        ),
        .library(
            name: "SwiftFileSystemFoundationCompat",
            targets: ["SwiftFileSystemFoundationCompat"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-forks/swift-system", branch: "main"),
        .package(url: "https://github.com/rule-codes/deque", branch: "main"),
        .package(url: "https://github.com/rule-codes/queue", branch: "main"),
        .package(url: "https://github.com/apple/swift-docc-plugin", from: "1.0.0"),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "SwiftFileSystem",
            dependencies: [
                .product(name: "SystemPackage", package: "swift-system"),
                "CFileSystem",
                "PlatformCLib",
                "FileSystemCore",
                "SwiftFileSystemCommon"
            ],
            swiftSettings: [
                .enableExperimentalFeature("Lifetimes"),
                .enableExperimentalFeature("NonescapableTypes"),
                .enableExperimentalFeature("NoncopyableGenerics"),
                .enableExperimentalFeature("BorrowingSwitch"),
                .enableExperimentalFeature("SuppressedAssociatedTypesWithDefaults")
            ]
        ),
        .target(
            name: "SwiftAsyncFileSystem",
            dependencies: [
                .product(name: "SystemPackage", package: "swift-system"),
                .product(name: "Deque", package: "deque"),
                .product(name: "Queue", package: "queue"),
                "CFileSystem",
                "PlatformCLib",
                "FileSystemCore",
                "SwiftFileSystemCommon",
                "SwiftFileSystem"
            ],
            swiftSettings: [
                .enableExperimentalFeature("Lifetimes"),
                .enableExperimentalFeature("NonescapableTypes"),
                .enableExperimentalFeature("NoncopyableGenerics"),
                .enableExperimentalFeature("BorrowingSwitch"),
                .enableExperimentalFeature("SuppressedAssociatedTypesWithDefaults"),
                .enableUpcomingFeature("NonisolatedNonsendingByDefault")
            ]
        ),
        .target(
            name: "FileSystemCore", 
            dependencies: [
                .product(name: "SystemPackage", package: "swift-system"),
                "CFileSystem",
                "PlatformCLib"
            ],
            swiftSettings: [
                .enableExperimentalFeature("Lifetimes"),
                .enableExperimentalFeature("NonescapableTypes"),
                .enableExperimentalFeature("NoncopyableGenerics"),
                .enableExperimentalFeature("BorrowingSwitch"),
                .enableExperimentalFeature("SuppressedAssociatedTypesWithDefaults")
            ]
        ),
        .target(
            name: "SwiftFileSystemCommon",
            dependencies: [
                .product(name: "SystemPackage", package: "swift-system"),
                "PlatformCLib",
                "FileSystemCore"
            ],
            swiftSettings: [
                .enableExperimentalFeature("Lifetimes"),
                .enableExperimentalFeature("NonescapableTypes"),
                .enableExperimentalFeature("NoncopyableGenerics"),
                .enableExperimentalFeature("BorrowingSwitch"),
                .enableExperimentalFeature("SuppressedAssociatedTypesWithDefaults")
            ]
        ),
        .target(
            name: "SwiftFileSystemFoundationCompat",
            dependencies: ["SwiftFileSystem"],
            swiftSettings: [
                .enableExperimentalFeature("Lifetimes"),
            ]
        ),
        .target(
            name: "CFileSystem",
            publicHeadersPath: "",
            linkerSettings: [
                .linkedLibrary("ntdll", .when(platforms: [.windows]))
            ]
        ),
        .target(
            name: "PlatformCLib",
            dependencies: ["CFileSystem"]
        ),
        .testTarget(
            name: "FileSystemTests",
            dependencies: ["SwiftFileSystem", "SwiftAsyncFileSystem", "SwiftFileSystemFoundationCompat"],
            swiftSettings: [
                .enableUpcomingFeature("NonisolatedNonsendingByDefault")
            ]
        ),
    ]
)
