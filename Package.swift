// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorNativeMarket",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorNativeMarket",
            targets: ["NativeMarketPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "NativeMarketPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/NativeMarketPlugin"),
        .testTarget(
            name: "NativeMarketPluginTests",
            dependencies: ["NativeMarketPlugin"],
            path: "ios/Tests/NativeMarketPluginTests")
    ]
)
