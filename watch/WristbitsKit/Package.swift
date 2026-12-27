// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "WristbitsKit",
    // macOS is only here so that `swift test` runs without a simulator.
    platforms: [.watchOS("26.0"), .macOS(.v14)],
    products: [.library(name: "WristbitsKit", targets: ["WristbitsKit"])],
    targets: [
        .target(name: "WristbitsKit"),
        .testTarget(name: "WristbitsKitTests", dependencies: ["WristbitsKit"]),
    ]
)
