// swift-tools-version: 5.5

import PackageDescription

let package = Package(
    name: "package_minimum_os_below_oldest_supported",
    dependencies: [
        .package(path: "third_party/below_oldest_supported"),
    ]
)
