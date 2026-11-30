#!/usr/bin/env bash
# Fetches swiftpkg_mybin, which declares a local binaryTarget with a .zip path.
# Pass a rules_swift_package_manager checkout to test it instead of the BCR
# release: ./run.sh /path/to/rules_swift_package_manager
set -euo pipefail
cd "$(dirname "$0")"

args=()
if [[ $# -gt 0 ]]; then
  args+=("--override_module=rules_swift_package_manager=$(cd "$1" && pwd)")
fi

# Generate a minimal but structurally valid XCFramework zip for the binaryTarget
# in third_party/mybin.  An empty Info.plist is not enough — swift package
# describe checks for AvailableLibraries and a framework binary.
make_zip() {
  local script_dir
  script_dir="$(pwd)"
  local zip_path="${script_dir}/third_party/mybin/MyBin.zip"
  [[ -f "${zip_path}" ]] && return 0

  local tmp
  tmp="$(mktemp -d)"
  trap 'rm -rf "${tmp}"' RETURN

  local xcf="${tmp}/MyBin.xcframework"
  local slice="${xcf}/ios-arm64_x86_64-simulator"
  local fw="${slice}/MyBin.framework"
  mkdir -p "${fw}"

  # Root XCFramework Info.plist: lists available library slices.
  cat > "${xcf}/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>AvailableLibraries</key>
    <array>
        <dict>
            <key>LibraryIdentifier</key>
            <string>ios-arm64_x86_64-simulator</string>
            <key>LibraryPath</key>
            <string>MyBin.framework</string>
            <key>SupportedArchitectures</key>
            <array>
                <string>arm64</string>
                <string>x86_64</string>
            </array>
            <key>SupportedPlatform</key>
            <string>ios</string>
            <key>SupportedPlatformVariant</key>
            <string>simulator</string>
        </dict>
    </array>
    <key>CFBundlePackageType</key>
    <string>XFWK</string>
    <key>XCFrameworkFormatVersion</key>
    <string>1.0</string>
</dict>
</plist>
PLIST

  # Framework Info.plist.
  cat > "${fw}/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>MyBin</string>
    <key>CFBundleIdentifier</key>
    <string>com.example.MyBin</string>
    <key>CFBundlePackageType</key>
    <string>FMWK</string>
    <key>CFBundleVersion</key>
    <string>1</string>
</dict>
</plist>
PLIST

  # Minimal Mach-O static library — rspm reads the binary header to determine
  # the link type, so the file must be a valid Mach-O, not an empty stub.
  printf 'void MyBin_stub(void){}' | \
    xcrun clang -x c -arch arm64 -arch x86_64 \
      -target arm64-apple-ios16.0-simulator -c - -o "${tmp}/stub.o" 2>/dev/null || \
  printf 'void MyBin_stub(void){}' | \
    xcrun clang -x c -arch arm64 -c - -o "${tmp}/stub.o"
  xcrun libtool -static "${tmp}/stub.o" -o "${fw}/MyBin" 2>/dev/null || \
    xcrun ar rcs "${fw}/MyBin" "${tmp}/stub.o"

  (cd "${tmp}" && zip -qr "${zip_path}" MyBin.xcframework)
}

make_zip

bazel fetch "${args[@]+"${args[@]}"}" @swiftpkg_mybin//:MyBin.rspm
echo "fetch succeeded — swift package describe ran on the extracted XCFramework"
