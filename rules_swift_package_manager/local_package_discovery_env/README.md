# rules_swift_package_manager: transitive local packages are discovered without `env`

`from_package(env = ...)` passes environment variables to `swift package` for the root
package and for every package repository. The extension also discovers transitive local
packages, but describes them without `env`.

`third_party/env_gated` is a local package that depends on the local `../env_gated_dep` only
when `REPRO_ENV` is `1`, and `MODULE.bazel` sets it:

```starlark
swift_deps.from_package(
    env = {"REPRO_ENV": "1"},
    swift = "//:Package.swift",
)
```

Discovery sees `env_gated` without the dependency, so no repository is declared for
`env_gated_dep`. The repository of `env_gated` is then evaluated with `env` and refers to it.

## Running

```sh
./run.sh
```

With rules_swift_package_manager 1.26.0 from BCR:

```
ERROR: no such package '@@[unknown repo 'swiftpkg_env_gated_dep' requested from @@rules_swift_package_manager++swift_deps+swiftpkg_env_gated (did you mean 'swiftpkg_env_gated'?)]//'
```

To try a local checkout instead of the release:

```sh
./run.sh /path/to/rules_swift_package_manager
```

With `env` passed during discovery the analysis succeeds.

Checked with Bazel 9.3.3, Xcode 26.2, macOS 15.7.
