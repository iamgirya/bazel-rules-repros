# conditional_import_links_framework

An Objective-C package target that guards system-framework imports with
`#if PERMISSION_EVENTS` / `#if PERMISSION_ASSISTANT` and sets those flags to `0`
via `cSettings: [.define("PERMISSION_EVENTS", to: "0"), ...]` in its manifest.

SwiftPM/Xcode compile those imports out and do not link `EventKit` or `Intents`;
the textual import scanner in rules_swift_package_manager 1.26.0 reads every
`#import` line and adds both frameworks to `sdk_frameworks` and `linkopts` anyway.

## Expected (`swift build`)

The disabled frameworks are absent from the linked binary.

## Actual (rspm 1.26.0 from BCR)

```
sdk_frameworks = ["EventKit", "Foundation", "Intents", ...]
linkopts = ["-framework EventKit", "-framework Foundation", "-framework Intents", ...]
```

## With the fix

```
sdk_frameworks = ["Foundation", ...]
linkopts = ["-framework Foundation", ...]
```

## Reproduce

```
./run.sh                                    # 1.26.0 from BCR (shows the bug)
./run.sh /path/to/rspm/checkout            # with fix (shows only Foundation)
```
