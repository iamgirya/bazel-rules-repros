# rules_swift_package_manager: a package declaring a minimum OS below the oldest supported one is built for it

`third_party/below_oldest_supported` declares `platforms: [.iOS(.v11)]` and uses
`NWPathMonitor` (iOS 12.0) without an availability check. Xcode builds such a package for
iOS 12.0, the oldest version it supports, so the code compiles; the log shows
`-target arm64-apple-ios12.0-simulator` for the package. rules_swift_package_manager builds
it for iOS 11.0, the declared version.

## Running

```sh
./run.sh
```

With rules_swift_package_manager 1.26.0 from BCR:

```
error: 'NWPathMonitor' is only available in iOS 12.0 or newer
```

To try a local checkout instead of the release:

```sh
./run.sh /path/to/rules_swift_package_manager
```

With the declared version raised to the oldest supported one the app builds.

Checked with Bazel 9.3.3, Xcode 26.2, macOS 15.7.
