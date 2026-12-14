// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "mybin",
    products: [
        .library(name: "MyBin", targets: ["MyBin"]),
    ],
    targets: [
        // Local binaryTarget with a .zip path.
        .binaryTarget(
            name: "MyBin",
            path: "MyBin.zip"
        ),
    ]
)
