# objc_resource_bundle_accessor_import

Reproduces: rules_swift_package_manager issue #<ISSUE>

An Objective-C target with resources fails to build when its source
explicitly imports `resource_bundle_accessor.h`.

SwiftPM generates `resource_bundle_accessor.h` in a target-specific
derived-sources directory and adds that directory to the header search path, so
`#import "resource_bundle_accessor.h"` works. `rules_swift_package_manager`
1.26.0 names the generated header `*_ObjcResourceBundleAccessor.h` and does not
add the directory to the include path, so the explicit import fails.

## Reproduce

```
./run.sh
```

Expected: build succeeds.  
Actual (rspm 1.26.0): `'resource_bundle_accessor.h' file not found`

## Verify the fix

```
./run.sh /path/to/rules_swift_package_manager  # checked-out fix branch
```

## Versions

- rules_swift_package_manager 1.26.0
- Bazel 9.3.3
- Xcode 26.2
