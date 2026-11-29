#!/bin/zsh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
APP_DIR="$ROOT/WaterPet.app"

echo "1. Preparing WaterPet.app bundle structure..."
rm -rf "$APP_DIR"
mkdir -p "$APP_DIR/Contents/MacOS"
mkdir -p "$APP_DIR/Contents/Resources/shaosiyuan"
mkdir -p "$APP_DIR/Contents/Resources/texas"
mkdir -p "$APP_DIR/Contents/Resources/lappland"
mkdir -p "$APP_DIR/Contents/Resources/peashooter"
mkdir -p "$APP_DIR/Contents/Resources/cattail"
mkdir -p "$APP_DIR/Contents/Resources/zh-Hans.lproj"
mkdir -p "$APP_DIR/Contents/Resources/zh_CN.lproj"

cp "$ROOT/Assets/shaosiyuan/"*.png "$APP_DIR/Contents/Resources/shaosiyuan/"
cp "$ROOT/Assets/texas/"*.png "$APP_DIR/Contents/Resources/texas/"
cp "$ROOT/Assets/lappland/"*.png "$APP_DIR/Contents/Resources/lappland/"
cp "$ROOT/Assets/peashooter/"*.png "$APP_DIR/Contents/Resources/peashooter/"
cp "$ROOT/Assets/cattail/"*.png "$APP_DIR/Contents/Resources/cattail/"
cp "$ROOT/Assets/shaosiyuan/"*.png "$APP_DIR/Contents/Resources/"

cat > "$APP_DIR/Contents/Resources/zh-Hans.lproj/InfoPlist.strings" <<'STR'
"CFBundleDisplayName" = "少司缘喝水小宠";
"CFBundleName" = "少司缘喝水小宠";
STR
cp "$APP_DIR/Contents/Resources/zh-Hans.lproj/InfoPlist.strings" "$APP_DIR/Contents/Resources/zh_CN.lproj/InfoPlist.strings"

echo "2. Building macOS AppIcon.icns..."
SRC_ICON="$ROOT/Assets/shaosiyuan/stage3.png"
/usr/bin/python3 - "$SRC_ICON" "$APP_DIR/Contents/Resources/AppIcon.icns" <<'PY'
import struct, sys
png = open(sys.argv[1], 'rb').read()
chunk = b'ic09' + struct.pack('>I', 8 + len(png)) + png
icns = b'icns' + struct.pack('>I', 8 + len(chunk)) + chunk
open(sys.argv[2], 'wb').write(icns)
PY

cat > "$APP_DIR/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleDevelopmentRegion</key>
  <string>zh_CN</string>
  <key>CFBundleDisplayName</key>
  <string>少司缘喝水小宠</string>
  <key>CFBundleExecutable</key>
  <string>WaterPet</string>
  <key>CFBundleIconFile</key>
  <string>AppIcon</string>
  <key>CFBundleIdentifier</key>
  <string>com.antigravity.waterpet</string>
  <key>CFBundleInfoDictionaryVersion</key>
  <string>6.0</string>
  <key>CFBundleName</key>
  <string>少司缘喝水小宠</string>
  <key>CFBundlePackageType</key>
  <string>APPL</string>
  <key>CFBundleShortVersionString</key>
  <string>1.0.0</string>
  <key>CFBundleVersion</key>
  <string>1</string>
  <key>LSHasLocalizedDisplayName</key>
  <true/>
  <key>LSMinimumSystemVersion</key>
  <string>13.0</string>
  <key>LSUIElement</key>
  <true/>
  <key>NSHighResolutionCapable</key>
  <true/>
</dict>
</plist>
PLIST

echo "3. Compiling native Swift macOS executable..."
/usr/bin/swiftc -O -swift-version 5 -parse-as-library \
  "$ROOT/Sources/WaterPetApp.swift" \
  -o "$APP_DIR/Contents/MacOS/WaterPet"

/usr/bin/codesign --force --deep --sign - "$APP_DIR"
echo "✅ Successfully built $APP_DIR"
