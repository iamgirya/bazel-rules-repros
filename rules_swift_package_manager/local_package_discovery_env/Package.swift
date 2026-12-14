// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "local_package_discovery_env_repro",
    dependencies: [
        .package(path: "third_party/env_gated"),
    ],
    targets: []
)
