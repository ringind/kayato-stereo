#!/bin/bash
# Makes "build/KAYATO Blood.app" from build/kayato: macOS ties the permissions for sound, microphone and home network
# to an app with a name, an identifier and a signature. Run on the Mac, after `blood build`.
#   tools/bundle.sh            for this Mac, signed with your own development certificate if there is one
#   tools/bundle.sh release    for others, as a disk image: signed with the certificate that KAYATO_SIGN names (its fingerprint), else ad hoc
set -euo pipefail
cd "$(dirname "$0")/.."
version=$(sed -n 's/^ *version: "\(.*\)"$/\1/p' app/package.blood)
grep -qF "VERSION: str = \"$version\"" app/src/setup/setup.blood || { echo "app/src/setup/setup.blood names another version than app/package.blood ($version)" >&2; exit 1; }
release=; [ "${1:-}" = release ] && release=1
app="build/KAYATO Blood.app"; [ -n "$release" ] && app="build/release/KAYATO Blood.app"
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources/de.lproj" "$work/k.iconset"
cp build/kayato "$app/Contents/MacOS/kayato"
cp app/assets/* "$app/Contents/Resources/"
sips -s format png app/assets/kayato-icon.webp --out "$work/icon.png" >/dev/null
for s in 16 32 128 256 512; do
  sips -z $s $s "$work/icon.png" --out "$work/k.iconset/icon_${s}x${s}.png" >/dev/null
  sips -z $((2 * s)) $((2 * s)) "$work/icon.png" --out "$work/k.iconset/icon_${s}x${s}@2x.png" >/dev/null
done
iconutil -c icns "$work/k.iconset" -o "$app/Contents/Resources/kayato.icns"
cp -R LICENSE THIRD_PARTY_NOTICES.md licenses "$app/Contents/Resources/"
cat > "$app/Contents/Info.plist" <<P
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleName</key><string>KAYATO Blood</string>
  <key>CFBundleIdentifier</key><string>local.kayato.stereo.blood</string>
  <key>CFBundleExecutable</key><string>kayato</string>
  <key>CFBundleIconFile</key><string>kayato</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>$version</string>
  <key>CFBundleVersion</key><string>$version</string>
  <key>CFBundleDevelopmentRegion</key><string>en</string>
  <key>CFBundleLocalizations</key><array><string>en</string><string>de</string></array>
  <key>LSMinimumSystemVersion</key><string>15.0</string>
  <key>NSHighResolutionCapable</key><true/>
  <key>NSAudioCaptureUsageDescription</key><string>The sound of the other Mac apps (Spotify too) runs through the stack’s amplifier and equalizer and can be recorded.</string>
  <key>NSMicrophoneUsageDescription</key><string>The stack plays the sound card input on the A-676 AUX.</string>
  <key>NSLocalNetworkUsageDescription</key><string>The app controls hi-fi units through Home Assistant on the home network (socket, infrared).</string>
  <key>NSAppTransportSecurity</key><dict><key>NSAllowsArbitraryLoads</key><true/></dict>
</dict></plist>
P
cat > "$app/Contents/Resources/de.lproj/InfoPlist.strings" <<'P'
"NSAudioCaptureUsageDescription" = "Der Ton der anderen Mac-Apps (auch Spotify) läuft über Verstärker und Equalizer der Anlage und kann aufgenommen werden.";
"NSMicrophoneUsageDescription" = "Die Anlage spielt am A-676 AUX den Eingang der Soundkarte.";
"NSLocalNetworkUsageDescription" = "Die App steuert Hi-Fi-Geräte über Home Assistant im Heimnetz (Steckdose, Infrarot).";
P
cat > "$work/ent.plist" <<'P'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict><key>com.apple.security.device.audio-input</key><true/></dict></plist>
P
# a lasting signature keeps the permissions from one build to the next; without one it is signed ad hoc
id=; kind="Apple Development"; stamp=
if [ -z "$release" ]; then id=$(security find-identity -v -p codesigning | awk '/Apple Development/ {print $2; exit}'); else
  if [ -n "${KAYATO_SIGN:-}" ]; then id=$KAYATO_SIGN; kind="Developer ID"; stamp=1; fi
  # paths of the Mac it was built on do not belong into a release
  strip -S -x "$app/Contents/MacOS/kayato"
  if grep -aqF "$HOME" "$app/Contents/MacOS/kayato"; then echo "the program contains the path $HOME" >&2; exit 1; fi
fi
codesign --force ${stamp:+--timestamp} --options runtime --entitlements "$work/ent.plist" --sign "${id:--}" "$app"
codesign --verify --strict "$app" && echo "$app (signature: $([ -n "$id" ] && echo "$kind" || echo "ad hoc"))"
if [ -n "$release" ]; then
  mkdir "$work/image"; cp -R "$app" "$work/image/"; ln -s /Applications "$work/image/Applications"
  hdiutil create -quiet -ov -volname "KAYATO Blood $version" -srcfolder "$work/image" -format UDZO "build/release/KAYATO-Blood-$version.dmg"
  if [ -n "$stamp" ]; then codesign --force --timestamp --identifier local.kayato.stereo.blood.image --sign "$id" "build/release/KAYATO-Blood-$version.dmg"; fi
  shasum -a 256 "build/release/KAYATO-Blood-$version.dmg"
fi
