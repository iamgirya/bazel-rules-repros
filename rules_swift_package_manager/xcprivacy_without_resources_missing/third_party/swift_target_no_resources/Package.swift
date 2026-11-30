// swift-tools-version:6.0

import PackageDescription

// Mirrors a Swift library that ships PrivacyInfo.xcprivacy with no `resources`
// entry. Since tools-version 6.0, Xcode auto-copies the file into the resource
// bundle (xcprivacyCopied rule). rspm must replicate this.
let package = Package(
    name: "swift-target-no-resources",
    platforms: [.iOS(.v15), .macOS(.v13)],
    products: [
        .library(name: "SwiftTargetNoResources", targets: ["SwiftTargetNoResources"]),
    ],
    targets: [
        .target(
            name: "SwiftTargetNoResources"
            // No `resources` entry — PrivacyInfo.xcprivacy is implicitly discovered
        ),
    ]
)
