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
            url: "https://github.com/bizarc/openkeri/releases/download/packages-v0.1.1/OpenKERIC.xcframework.zip",
            checksum: "02c41039602e9f3108643e7702211517bb960fbf1d82b19e7cfb291f7e0a5e1f"),
        .target(name: "OpenKERI", dependencies: ["COpenKERI"]),
    ]
)
