// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "objc_resource_bundle_accessor_import_repro",
    dependencies: [
        .package(path: "third_party/objc_with_resources"),
    ]
)
