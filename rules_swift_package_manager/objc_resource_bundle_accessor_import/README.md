# rules_swift_package_manager: Objective-C sources can't import `resource_bundle_accessor.h`

For an Objective-C target with resources, Xcode generates `resource_bundle_accessor.h` in the
target's `DerivedSources` directory and puts that directory on the header search path, so a
source can `#import "resource_bundle_accessor.h"`. rules_swift_package_manager names the
generated header `<target>_ObjcResourceBundleAccessor.h` and doesn't add its directory to the
include path, so the import fails.

`third_party/objc_with_resources` is a local package with such a target.
`xcodebuild -scheme objc_with_resources -destination 'generic/platform=iOS Simulator' build`
in that directory succeeds.

## Running

```sh
./run.sh
```

With rules_swift_package_manager 1.26.0 from BCR:

```
fatal error: 'resource_bundle_accessor.h' file not found
```

To try a local checkout instead of the release:

```sh
./run.sh /path/to/rules_swift_package_manager
```

With the header generated under its Xcode name and directory the build succeeds.

Checked with Bazel 9.3.3, Xcode 26.2, macOS 15.7.
