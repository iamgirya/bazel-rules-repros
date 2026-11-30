// swift-tools-version: 5.7

import PackageDescription

let package = Package(
    name: "xcprivacy_without_resources_missing",
    dependencies: [
        .package(path: "third_party/swift_target_no_resources"),
    ]
)
