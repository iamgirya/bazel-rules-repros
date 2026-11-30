// swift-tools-version: 5.5
import PackageDescription

let package = Package(
    name: "BelowOldestSupported",
    platforms: [.iOS(.v11)],
    products: [.library(name: "BelowOldestSupported", targets: ["BelowOldestSupported"])],
    targets: [
        .target(
            name: "BelowOldestSupported",
            linkerSettings: [.linkedFramework("Network")]
        )
    ]
)
