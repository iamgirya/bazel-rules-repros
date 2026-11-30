// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "conditional_import_repro",
    dependencies: [
        .package(path: "third_party/permission_handler_stub"),
    ]
)
