# Bazel rules repros

Minimal repros for bugs in Bazel rules that I report upstream. Each directory is a
standalone Bazel module with its own `README.md` and `run.sh`; run it from that directory.

| Repro | Rules | Upstream |
| --- | --- | --- |
| [`registry_patches_ignored`](rules_swift_package_manager/registry_patches_ignored) | rules_swift_package_manager | [#2704](https://github.com/cgrindel/rules_swift_package_manager/issues/2704) `configure_package` patches are ignored for registry packages |
| [`excluded_files_not_included`](rules_swift_package_manager/excluded_files_not_included) | rules_swift_package_manager | [#2711](https://github.com/cgrindel/rules_swift_package_manager/issues/2711) Excluded files of a C target are missing from the build |
| [`local_package_external_manifest`](rules_swift_package_manager/local_package_external_manifest) | rules_swift_package_manager | [#2713](https://github.com/cgrindel/rules_swift_package_manager/issues/2713) Local package not found when `Package.swift` is in another repository |
| [`xcprivacy_without_resources_missing`](rules_swift_package_manager/xcprivacy_without_resources_missing) | rules_swift_package_manager | [#2739](https://github.com/cgrindel/rules_swift_package_manager/issues/2739) `PrivacyInfo.xcprivacy` without a `resources` entry is not bundled |
| [`objc_resource_bundle_accessor_import`](rules_swift_package_manager/objc_resource_bundle_accessor_import) | rules_swift_package_manager | [#2740](https://github.com/cgrindel/rules_swift_package_manager/issues/2740) Objective-C sources can't import `resource_bundle_accessor.h` |
| [`conditional_import_links_framework`](rules_swift_package_manager/conditional_import_links_framework) | rules_swift_package_manager | [#2741](https://github.com/cgrindel/rules_swift_package_manager/issues/2741) Objective-C target links framework imported only in a disabled `#if` branch |
| [`package_minimum_os_below_oldest_supported`](rules_swift_package_manager/package_minimum_os_below_oldest_supported) | rules_swift_package_manager | [#2742](https://github.com/cgrindel/rules_swift_package_manager/issues/2742) Packages declaring a minimum OS below the oldest supported version are built for it |
| [`local_binary_target_zip`](rules_swift_package_manager/local_binary_target_zip) | rules_swift_package_manager | [#2743](https://github.com/cgrindel/rules_swift_package_manager/issues/2743) Packages with a local `.zip` binary target fail to load |
| [`shared_header_search_paths_fetch_time`](rules_swift_package_manager/shared_header_search_paths_fetch_time) | rules_swift_package_manager | [#2749](https://github.com/cgrindel/rules_swift_package_manager/pull/2749) Benchmark: slow cold fetch when many targets share header search paths |
| [`local_package_discovery_env`](rules_swift_package_manager/local_package_discovery_env) | rules_swift_package_manager | [#2802](https://github.com/cgrindel/rules_swift_package_manager/issues/2802) Transitive local packages are discovered without `from_package(env = ...)` |
| [`framework_same_bundle_name`](rules_apple/framework_same_bundle_name) | rules_apple | [#3142](https://github.com/bazelbuild/rules_apple/pull/3142) Dynamic frameworks with the same bundle name can't be built in one package (our #3154 closed in favor of it) |
| [`xcframework_binary_named_dsym`](rules_apple/xcframework_binary_named_dsym) | rules_apple | [#3155](https://github.com/bazelbuild/rules_apple/pull/3155) A dSYM named after the framework binary is dropped from an XCFramework import |
| [`actool_legacy_app_icon_slots`](rules_apple/actool_legacy_app_icon_slots) | rules_apple | [#3194](https://github.com/bazelbuild/rules_apple/pull/3194) Notices about icon slots of old iOS releases fail the asset catalog build |
| [`static_xcframework_privacy_manifest_dropped`](rules_apple/static_xcframework_privacy_manifest_dropped) | rules_apple | [#3195](https://github.com/bazelbuild/rules_apple/pull/3195) Privacy manifests are dropped from static XCFrameworks ([#3133](https://github.com/bazelbuild/rules_apple/issues/3133)) |
