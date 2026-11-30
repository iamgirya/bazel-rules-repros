# rules_swift_package_manager: `PrivacyInfo.xcprivacy` without a `resources` entry is not bundled

With tools version 6.0, Xcode copies a target's `PrivacyInfo.xcprivacy` into its resource
bundle even if `resources` doesn't list it (SwiftPM's `xcprivacyCopied` rule).
rules_swift_package_manager takes resources only from `resources`, so such a target gets no
resource bundle and the app ships without the privacy manifest.

`third_party/swift_target_no_resources` is a local package (tools version 6.0) with one Swift
target, a `PrivacyInfo.xcprivacy` next to its sources and no `resources` entry.

## Running

```sh
./run.sh
```

With rules_swift_package_manager 1.26.0 from BCR:

```
ERROR: no such target '@@rules_swift_package_manager++swift_deps+swiftpkg_swift_target_no_resources//:SwiftTargetNoResources.rspm_resource_bundle'
```

To try a local checkout instead of the release:

```sh
./run.sh /path/to/rules_swift_package_manager
```

With the manifest bundled the query prints the resource bundle target.

Checked with Bazel 9.3.3, Xcode 26.2, macOS 15.7.
