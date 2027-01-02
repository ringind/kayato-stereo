#!/bin/bash
# On GitHub's Mac: has Apple check the disk image and fastens the answer to it. tools/notarize.sh IMAGE
# Most answers come within minutes, but Apple may look at the first ones for days. After 40 minutes the image goes out without
# the fastened answer: macOS then asks Apple by itself at the first start.
set -euo pipefail
umask 077
key="$RUNNER_TEMP/notary.p8"
printf '%s\n' "$ASC_KEY" > "$key"
auth=(--key "$key" --key-id "$ASC_KEY_ID" --issuer "$ASC_ISSUER_ID")
field() { plutil -extract "$1" raw -o - -; }
id=$(xcrun notarytool submit "$1" "${auth[@]}" --output-format plist | field id)
echo "Sent to Apple as $id"
xcrun notarytool wait "$id" "${auth[@]}" --timeout "${KAYATO_WAIT:-40m}" || true
state=$(xcrun notarytool info "$id" "${auth[@]}" --output-format plist | field status)
echo "Apple says: $state"
case "$state" in
  Accepted)
    for i in 1 2 3 4 5; do xcrun stapler staple "$1" && break; [ "$i" != 5 ] || exit 1; sleep 30; done
    xcrun stapler validate "$1"
    spctl --assess --type open --context context:primary-signature --verbose=2 "$1" ;;
  "In Progress") echo "::warning::Apple is still checking $id. The image goes out signed; macOS asks Apple for the answer at the first start" ;;
  *) xcrun notarytool log "$id" "${auth[@]}" || true; echo "::error::Apple did not accept the app"; exit 1 ;;
esac
