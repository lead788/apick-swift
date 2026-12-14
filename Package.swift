// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "ApickAPI",
    platforms: [
        .macOS(.v12), .iOS(.v15), .tvOS(.v15), .watchOS(.v8)
    ],
    products: [
        .library(name: "ApickAPI", targets: ["ApickAPI"])
    ],
    targets: [
        .target(name: "ApickAPI"),
        .testTarget(name: "ApickAPITests", dependencies: ["ApickAPI"])
    ]
)
