#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."

vp exec wxt build -b safari --mv2
APP_VERSION="$(plutil -extract version raw .output/safari-mv2/manifest.json)"
app="小红 RedNote Tweak.app"
export APP_VERSION
IFS=. read -r major minor patch <<< "$APP_VERSION"
export BUILD_NUMBER=$((major * 10000 + minor * 100 + patch))

iconset=.output/AppIcon.iconset
mkdir -p "$iconset"
for size in 16 32 128 256 512; do
  sips -z "$size" "$size" assets/icon.png --out "$iconset/icon_${size}x${size}.png" >/dev/null
  sips -z "$((size * 2))" "$((size * 2))" assets/icon.png --out "$iconset/icon_${size}x${size}@2x.png" >/dev/null
done
iconutil -c icns "$iconset"
xcodegen generate --spec safari/project.yml
xcodebuild -quiet -project safari/RedNoteTweak.xcodeproj -scheme RedNoteTweak \
  -configuration Release -destination 'generic/platform=macOS' \
  -derivedDataPath "$PWD/.output/safari-build" clean build
# Remove stale hashed chunks when replacing a previous build.
rsync -a --delete ".output/safari-build/Build/Products/Release/$app/" ".output/$app/"
codesign --verify --deep --strict ".output/$app"
diff -qr .output/safari-mv2 ".output/$app/Contents/PlugIns/SafariExtension.appex/Contents/Resources"
echo "Built .output/$app"

if [[ "${1:-}" == --zip ]]; then
  archive=".output/rednote-tweak-$APP_VERSION-safari.zip"
  ditto -c -k --keepParent ".output/$app" "$archive"
  echo "Created $archive"
fi
