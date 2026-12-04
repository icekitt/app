#!/bin/bash
# Build an UNSIGNED .ipa locally (needs macOS + Xcode).
# Then sign it with Sideloadly / AltStore using your own Apple ID.
set -euo pipefail
cd "$(dirname "$0")"

xcodebuild \
  -project ImageKeys.xcodeproj \
  -target ImageKeys \
  -configuration Release \
  -sdk iphoneos \
  SYMROOT="$PWD/build" \
  CODE_SIGN_IDENTITY="" \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGNING_ALLOWED=NO \
  build

APP="build/Release-iphoneos/ImageKeys.app"
[ -d "$APP/PlugIns/ImageKeysKeyboard.appex" ] || { echo "keyboard extension missing"; exit 1; }

rm -rf Payload ImageKeys-unsigned.ipa
mkdir Payload
cp -R "$APP" Payload/
zip -qry ImageKeys-unsigned.ipa Payload
echo "→ $(pwd)/ImageKeys-unsigned.ipa"
