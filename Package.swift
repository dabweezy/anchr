// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ANCHR",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "ANCHR",
            targets: ["ANCHR"]),
    ],
    targets: [
        .target(
            name: "ANCHR",
            dependencies: []),
        .testTarget(
            name: "ANCHRTests",
            dependencies: ["ANCHR"]),
    ]
)
