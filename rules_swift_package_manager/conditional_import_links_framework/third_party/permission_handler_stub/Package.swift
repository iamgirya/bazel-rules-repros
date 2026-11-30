// swift-tools-version: 5.9

import PackageDescription

// Minimal reproduction of the permission_handler_apple pattern:
// an Objective-C target imports system frameworks only inside #if guards
// whose values are set to 0 by cSettings.define in the manifest.
// SwiftPM/Xcode compile those imports out and do not link the frameworks;
// rules_swift_package_manager includes them anyway.
let package = Package(
    name: "permission_handler_stub",
    products: [
        .library(name: "PermissionHandlerStub", targets: ["PermissionHandlerStub"]),
    ],
    targets: [
        .target(
            name: "PermissionHandlerStub",
            cSettings: [
                // Permissions are disabled by setting the flag to 0.
                .define("PERMISSION_EVENTS", to: "0"),
                .define("PERMISSION_ASSISTANT", to: "0"),
            ]
        ),
    ]
)
