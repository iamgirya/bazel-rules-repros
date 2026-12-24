# rules_apple: legacy app icon slot notices fail the build

`actool` emits notices for legacy iPhone/iPad icon sizes (57x57, 72x72, 50x50) when the
deployment target is higher than the iOS version those sizes applied to. `xctoolrunner` promotes
actool notices to errors, so `AssetCatalogCompile` fails:

```
error: 57x57@2x app icons only apply to iPhone apps targeting releases of iOS prior to 7.0
error: 57x57 app icons only apply to iPhone apps targeting releases of iOS prior to 7.0
```

`//:app` has an `AppIcon` set that includes 57x57@1x and 57x57@2x slots with `minimum_os_version = "15.0"`.

## Running

```sh
./run.sh
```

With rules_apple 5.5.0 from BCR the `AssetCatalogCompile` action fails with the 57x57 notices
promoted to errors.

To try a local checkout instead of the release:

```sh
./run.sh /path/to/rules_apple
```

With the fix the notices are suppressed and the build succeeds.

Checked with Bazel 9.4.0, Xcode 27.3, macOS 27.3.
