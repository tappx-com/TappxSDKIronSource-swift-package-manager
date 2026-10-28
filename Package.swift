// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "TappxIronSourceAdapter",
    platforms: [.iOS(.v13)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "TappxIronSourceAdapter",
            targets: ["TappxIronSourceAdapter"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/tappx-com/TappxSDK-swift-package-manager.git", from: "4.2.16"),
        .package(url: "https://github.com/ironsource-mobile/Unity-Ad-Quality-Swift-Package", exact: "9.2.1"),
        .package(url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package", exact: "9.3.0")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "TappxIronSourceAdapter",
            dependencies: [
                .product(name: "TappxSDK", package: "TappxSDK-swift-package-manager"),
                .product(name: "AdQuality", package: "Unity-Ad-Quality-Swift-Package"),
                .product(name: "UnityMediationSDK", package: "LevelPlay-Swift-Package")
            ],
            path: "TappxIronSourceAdapter"
        ),

    ],
    swiftLanguageModes: [.v6]
)
