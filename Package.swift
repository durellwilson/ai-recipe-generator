// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "AIRecipeGenerator",
    platforms: [.iOS(.v18), .macOS(.v15)],
    products: [
        .library(name: "AIRecipeGenerator", targets: ["AIRecipeGenerator"]),
    ],
    targets: [
        .target(name: "AIRecipeGenerator"),
    ]
)
