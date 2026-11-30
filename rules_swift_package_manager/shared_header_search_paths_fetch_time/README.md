# rules_swift_package_manager: slow cold fetch for packages with many targets sharing header search paths

Each clang target lists every header search path in its manifest with a `test -e` and a
`find` process. When many targets share the same search paths, the same directories are
listed again and again: here 45 Objective-C targets share 30 `headerSearchPath`s.

`third_party/vendor_pkg` is a local package with 45 `clang` targets. Each target has
the same 30 `cSettings: .headerSearchPath(...)` entries pointing to a shared directory.
`run.sh` generates the source files and measures cold repository-rule evaluation time
(each run uses a fresh `--output_base`).

## Running

Generate sources and run 5 cold fetches:

```sh
./run.sh
```

With rules_swift_package_manager 1.26.0 from BCR the median is about 23.7 s on an M3 Pro
Mac (runs: 23.3, 23.5, 23.7, 26.2, 30.9 s).

To test a local checkout with the fix applied:

```sh
./run.sh /path/to/rules_swift_package_manager
```

With each directory listed once per package the median is about 6.4 s (runs: 5.7, 6.1,
6.4, 6.5, 6.6 s), and the generated `BUILD.bazel` of the package is byte-identical.

Checked with Bazel 9.3.3, Xcode 26.2, macOS 15.
