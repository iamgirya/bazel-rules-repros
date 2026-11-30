// swift-tools-version: 5.5

import PackageDescription

// An Objective-C target with a resource whose source imports the generated
// resource_bundle_accessor.h explicitly.
let package = Package(
    name: "objc_with_resources",
    products: [
        .library(name: "ObjcWithResources", targets: ["ObjcWithResources"]),
    ],
    targets: [
        .target(
            name: "ObjcWithResources",
            resources: [.process("Resources/greeting.txt")]
        ),
    ]
)
