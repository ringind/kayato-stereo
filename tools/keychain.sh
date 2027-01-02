#!/bin/bash
# On GitHub's Mac: puts the certificate from the secrets into a keychain of its own and names it to the next steps as KAYATO_SIGN.
# Without the secret DEVELOPER_ID_P12 it does nothing, and the release is signed ad hoc.
set -euo pipefail
[ -n "${DEVELOPER_ID_P12:-}" ] || { echo "::notice::No Developer ID certificate: this build is signed ad hoc and not notarized"; exit 0; }
for v in DEVELOPER_ID_PASSWORD ASC_KEY ASC_KEY_ID ASC_ISSUER_ID; do [ -n "${!v:-}" ] || { echo "::error::The secret $v is missing"; exit 1; }; done
umask 077
chain="$RUNNER_TEMP/sign.keychain-db"; pass=$(openssl rand -hex 24)
# a copied text may have got line breaks. What is wrong with it is said by its kind only, for these logs are public
printf %s "$DEVELOPER_ID_P12" | tr -d '[:space:]' | openssl base64 -d -A > "$RUNNER_TEMP/sign.p12" 2>/dev/null || true
wrong() { echo "::error::DEVELOPER_ID_P12 $1. It has to be the whole content of DEVELOPER_ID_P12.txt"; exit 1; }
case "$DEVELOPER_ID_P12" in
  *"-----BEGIN"*) wrong "is a PEM text (a key, a request or a certificate)" ;;
  *DEVELOPER_ID_P12*|*.p12*|*.txt*) wrong "is the name of a file, not its content" ;;
esac
start=$(head -c 12 "$RUNNER_TEMP/sign.p12" | od -An -tx1 | tr -d " \n")
case "$start" in
  3082????020103*|3080020103*) ;;
  3082????3082*) wrong "is Apple's certificate without the key (the .cer file)" ;;
  "") wrong "is not base64 text (${#DEVELOPER_ID_P12} characters)" ;;
  *) wrong "is something else than a certificate with its key (${#DEVELOPER_ID_P12} characters)" ;;
esac
size=$(($(wc -c < "$RUNNER_TEMP/sign.p12")))
case "$start" in 3082*) [ "$size" = $((16#${start:4:4} + 4)) ] || wrong "is not complete ($size bytes instead of $((16#${start:4:4} + 4)))" ;; esac
DEVELOPER_ID_PASSWORD=$(printf %s "$DEVELOPER_ID_PASSWORD" | tr -d '\r\n')
security create-keychain -p "$pass" "$chain"
security set-keychain-settings -lut 7200 "$chain"
security unlock-keychain -p "$pass" "$chain"
security import "$RUNNER_TEMP/sign.p12" -k "$chain" -P "$DEVELOPER_ID_PASSWORD" -T /usr/bin/codesign >/dev/null
# Apple's certificate between its root and ours
curl -fsSL --retry 3 https://www.apple.com/certificateauthority/DeveloperIDG2CA.cer -o "$RUNNER_TEMP/between.cer"
security import "$RUNNER_TEMP/between.cer" -k "$chain" >/dev/null 2>&1 || echo "Apple's certificate between root and ours is here already"
security set-key-partition-list -S apple-tool:,apple:,codesign: -s -k "$pass" "$chain" >/dev/null
# shellcheck disable=SC2046
security list-keychains -d user -s "$chain" $(security list-keychains -d user | tr -d '"')
id=$(security find-identity -p codesigning "$chain" | awk '/^ *1\)/ {print $2; exit}')
[ -n "$id" ] || { echo "::error::The certificate in DEVELOPER_ID_P12 cannot sign"; exit 1; }
echo "KAYATO_SIGN=$id" >> "$GITHUB_ENV"
