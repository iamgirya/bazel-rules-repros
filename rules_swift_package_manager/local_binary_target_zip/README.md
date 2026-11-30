# rules_swift_package_manager: a package with a local `.zip` binary target fails to load

SwiftPM allows a binary target to point at a local zipped XCFramework:

```swift
.binaryTarget(name: "MyBin", path: "MyBin.zip")
```

Xcode builds packages that depend on it, but `swift package describe` fails on such a
manifest, and rules_swift_package_manager needs its output to load the package.

`third_party/mybin` is a local package with such a target. `run.sh` generates `MyBin.zip`
(a small iOS simulator XCFramework) and fetches the package.

## Running

```sh
./run.sh
```

With rules_swift_package_manager 1.26.0 from BCR:

```
Failed to execute SPM command.
  args: ['xcrun', 'swift', 'package', 'describe', '--type', 'json']
  return_code: 1
  stderr: error: The file "MyBin.zip" couldn't be opened.
```

`cd third_party/mybin && swift package describe` (after `./run.sh` generated the archive)
fails the same way without Bazel.

To try a local checkout instead of the release:

```sh
./run.sh /path/to/rules_swift_package_manager
```

With the archive extracted before `describe` the fetch succeeds.

Checked with Bazel 9.3.3, Xcode 26.2, macOS 15.7.
