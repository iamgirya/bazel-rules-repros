# rules_apple: PrivacyInfo.xcprivacy is dropped from static XCFrameworks

`make_xcframework.sh` builds `Sensor.xcframework` for the iOS simulator.
Its framework bundle has `PrivacyInfo.xcprivacy` at the root (like Sentry, Braze, GoogleMLKit),
not in `Resources/`. `//:app` imports it with `apple_static_xcframework_import`.

## Running

```sh
./run.sh
```

With rules_apple 5.5.0 from BCR the app bundle has no `PrivacyInfo.xcprivacy` in `Frameworks/`:

```
FAIL: PrivacyInfo.xcprivacy is absent from Frameworks/
```

To try a local checkout instead of the release:

```sh
./run.sh /path/to/rules_apple
```

With the fix the privacy manifest is present:

```
PASS: PrivacyInfo.xcprivacy is in Frameworks/Sensor.framework/
```

## Versioned-iOS variant

`./run.sh /path/to/rules_apple` also tests the versioned-iOS variant (pass `--versioned-ios` to
`make_xcframework.sh` to create it manually). It adds a `Versions/A/` directory to the iOS slice, a
simplified version of stock OpenCV's versioned iOS framework. On this synthetic layout #3092 alone
fails in the bundler; the real OpenCV layout builds but doesn't install. With the fix the versioned
slice is left unembedded (no `Versions/` in `Frameworks/`):

```
PASS: no Versions/ in Frameworks/Sensor.framework/ (framework not embedded or is flat)
```

Checked with Bazel 9.4.0, Xcode 27.3, macOS 27.3.
