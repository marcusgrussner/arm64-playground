// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "ARM64Playground",
    products: [
        .library(name: "BitLab", targets: ["BitLab"])
    ],
    targets: [
        .target(name: "CBits", publicHeadersPath: "include"),
        .target(name: "BitLab"),
        .testTarget(name: "BitLabTests", dependencies: ["BitLab", "CBits"])
    ]
)
