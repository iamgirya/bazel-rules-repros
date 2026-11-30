// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "BenchmarkHost",
    dependencies: [
        .package(path: "third_party/vendor_pkg"),
    ],
    targets: [
        .target(
            name: "BenchmarkHost",
            dependencies: [.product(name: "Target00", package: "vendor_pkg")],
        ),
    ]
)
