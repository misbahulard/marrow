#!/bin/sh
# Builds build/Marrow.app, then:
#   ./build.sh            nothing more
#   ./build.sh open       opens it
#   ./build.sh install    copies it to /Applications (or $APPS) and opens it
#   ./build.sh zip        packs build/Marrow.zip to copy to another Mac
set -eu
cd "$(dirname "$0")"
then=${1:-}
case "$then" in
    ""|open|install|zip) ;;
    *) echo "usage: $0 [open|install|zip]" >&2; exit 2 ;;
esac
app=build/Marrow.app
version=$(sed -n 's/^    version: "\(.*\)"$/\1/p' package.blood)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources" "$work/Marrow.iconset"
blood build marrow.main -o "$app/Contents/MacOS/Marrow"

for size in 16 32 128 256 512; do
    sips -s format png -Z "$size" dev/icon.svg --out "$work/Marrow.iconset/icon_${size}x${size}.png" >/dev/null
    sips -s format png -Z "$((size * 2))" dev/icon.svg --out "$work/Marrow.iconset/icon_${size}x${size}@2x.png" >/dev/null
done
cp LICENSE dev/licenses/* "$app/Contents/Resources/"
iconutil -c icns "$work/Marrow.iconset" -o "$app/Contents/Resources/Marrow.icns"

cat > "$app/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key><string>Marrow</string>
    <key>CFBundleIdentifier</key><string>dev.marrow.Marrow</string>
    <key>CFBundleName</key><string>Marrow</string>
    <key>CFBundleIconFile</key><string>Marrow</string>
    <key>CFBundlePackageType</key><string>APPL</string>
    <key>CFBundleShortVersionString</key><string>$version</string>
    <key>CFBundleVersion</key><string>$version</string>
    <key>LSMinimumSystemVersion</key><string>15.0</string>
    <key>NSHighResolutionCapable</key><true/>
</dict>
</plist>
PLIST
codesign --force --sign - "$app"
# macOS keeps an old icon until the date of the app itself changes.
touch "$app"
echo "$app"

case "$then" in
    open) open "$app" ;;
    install)
        apps=${APPS:-/Applications}
        to="$apps/Marrow.app"
        if [ -e "$to" ]; then
            # Replace only our own app, never another that has the name.
            id=$(defaults read "$to/Contents/Info" CFBundleIdentifier 2>/dev/null || true)
            if [ "$id" != dev.marrow.Marrow ]; then
                echo "$to is a different app; not replacing it" >&2
                exit 1
            fi
        fi
        fresh=$(mktemp -d "$apps/.marrow.XXXXXX")
        trap 'rm -rf "$work" "$fresh"' EXIT
        ditto "$app" "$fresh/Marrow.app"
        if [ -e "$to" ]; then mv "$to" "$fresh/old.app"; fi
        mv "$fresh/Marrow.app" "$to"
        echo "$to"
        open "$to"
        ;;
    zip)
        rm -f build/Marrow.zip
        ditto -c -k --keepParent "$app" build/Marrow.zip
        echo build/Marrow.zip
        ;;
esac
