#!/usr/bin/env bash
# Builds Sensor.xcframework for iOS simulator and device.
# The framework root has PrivacyInfo.xcprivacy (like Sentry, Braze, GoogleMLKit).
# Pass --versioned-ios to also build a variant with a Versions/ subdir in the iOS slice
# (simulating a malformed XCFramework like opencv2).
set -euo pipefail
cd "$(dirname "$0")"

versioned_ios=false
if [[ "${1:-}" == "--versioned-ios" ]]; then
  versioned_ios=true
fi

out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT

# Build for iOS simulator (x86_64)
sdk_sim=iphonesimulator
fw_sim="$out/sim/Sensor.framework"
mkdir -p "$fw_sim"
xcrun --sdk $sdk_sim clang -target x86_64-apple-ios15.0-simulator \
  -c sensor.m -o "$out/sensor_sim.o" -I.
xcrun libtool -static -o "$fw_sim/Sensor" "$out/sensor_sim.o"
cp sensor.h "$fw_sim/sensor.h"
cat > "$fw_sim/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleExecutable</key><string>Sensor</string>
  <key>CFBundleIdentifier</key><string>com.example.sensor</string>
  <key>CFBundlePackageType</key><string>FMWK</string>
  <key>CFBundleShortVersionString</key><string>1.0</string>
  <key>CFBundleVersion</key><string>1</string>
  <key>MinimumOSVersion</key><string>15.0</string>
</dict>
</plist>
PLIST

# PrivacyInfo.xcprivacy at the framework root (not in Resources/)
cat > "$fw_sim/PrivacyInfo.xcprivacy" <<PRIV
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>NSPrivacyTracking</key>
  <false/>
</dict>
</plist>
PRIV

rm -rf Sensor.xcframework
xcodebuild -create-xcframework \
  -framework "$fw_sim" \
  -output Sensor.xcframework >/dev/null
echo "Built Sensor.xcframework (flat iOS simulator slice, PrivacyInfo.xcprivacy at root)"

if $versioned_ios; then
  # Add a Versions/A/Resources/Info.plist inside the xcframework slice to simulate
  # the malformed opencv2-style layout (versioned iOS, no Versions/Current symlink).
  slice=$(ls Sensor.xcframework | grep -v Info.plist | head -1)
  mkdir -p "Sensor.xcframework/$slice/Sensor.framework/Versions/A/Resources"
  cp "Sensor.xcframework/$slice/Sensor.framework/Info.plist" \
     "Sensor.xcframework/$slice/Sensor.framework/Versions/A/Resources/Info.plist"
  echo "Added versioned layout to $slice (simulates opencv2 malformed XCFramework)"
fi
