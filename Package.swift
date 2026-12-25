// swift-tools-version: 6.0
// Written by packages/swift/release.sh of https://github.com/bizarc/openkeri, where changes go.
import PackageDescription

let package = Package(
    name: "OpenKERI",
    platforms: [.iOS(.v13), .macOS(.v11)],
    products: [.library(name: "OpenKERI", targets: ["OpenKERI"])],
    targets: [
        .binaryTarget(
            name: "COpenKERI",
            url: "https://github.com/bizarc/openkeri/releases/download/packages-v0.1.0/OpenKERIC.xcframework.zip",
            checksum: "eb7758fbde442892dd9c502dc4b9c75fce0a511d17d4ffd2ca4a05396cd36e81"),
        .target(name: "OpenKERI", dependencies: ["COpenKERI"]),
    ]
)
