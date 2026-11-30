// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "local_binary_target_zip_repro",
    dependencies: [
        .package(path: "third_party/mybin"),
    ],
    targets: []
)
