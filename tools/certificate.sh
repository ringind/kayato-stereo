#!/bin/bash
# Makes the Developer ID certificate with which GitHub signs a release. Needs no Mac, only bash and openssl: a private terminal in
# the browser (GitHub Codespaces) will do. Run it only where nobody else sees the screen, never in a workflow: its logs are public.
#   tools/certificate.sh request          makes the private key and the request for Apple
#   tools/certificate.sh finish FILE.cer  joins Apple's certificate with the key and writes the two secrets for GitHub
# Everything lies in the folder developer-id in your home folder (or in KAYATO_ID_DIR), outside the repository.
set -euo pipefail
umask 077
dir="${KAYATO_ID_DIR:-$HOME/developer-id}"
case "${1:-}" in
  request)
    [ ! -e "$dir/key.pem" ] || { echo "$dir/key.pem is there already; it belongs to the request beside it" >&2; exit 1; }
    mkdir -p "$dir"
    openssl genrsa -out "$dir/key.pem" 2048 2>/dev/null
    openssl req -new -sha256 -key "$dir/key.pem" -subj "/CN=KAYATO Developer ID" -out "$dir/request.certSigningRequest"
    echo "Upload to Apple: $dir/request.certSigningRequest" ;;
  finish)
    [ -f "${2:-}" ] || { echo "Name the .cer file that Apple made" >&2; exit 1; }
    openssl x509 -inform DER -in "$2" -out "$dir/certificate.pem" 2>/dev/null || openssl x509 -in "$2" -out "$dir/certificate.pem"
    [ "$(openssl x509 -in "$dir/certificate.pem" -noout -pubkey)" = "$(openssl rsa -in "$dir/key.pem" -pubout 2>/dev/null)" ] || { echo "This certificate does not belong to $dir/key.pem" >&2; exit 1; }
    openssl x509 -in "$dir/certificate.pem" -noout -subject | grep -q "Developer ID Application" || { echo "This is not a certificate of the type Developer ID Application" >&2; exit 1; }
    openssl rand -hex 24 | tr -d '\n' > "$dir/DEVELOPER_ID_PASSWORD.txt"
    # the keychain of macOS reads only these older ciphers
    openssl pkcs12 -export -inkey "$dir/key.pem" -in "$dir/certificate.pem" -name "KAYATO Developer ID" -keypbe PBE-SHA1-3DES -certpbe PBE-SHA1-3DES -macalg sha1 \
      -passout "file:$dir/DEVELOPER_ID_PASSWORD.txt" -out "$dir/developer-id.p12"
    openssl base64 -A -in "$dir/developer-id.p12" -out "$dir/DEVELOPER_ID_P12.txt"
    echo "The two secrets for GitHub, each the whole content of a file:"
    echo "  $dir/DEVELOPER_ID_P12.txt"
    echo "  $dir/DEVELOPER_ID_PASSWORD.txt" ;;
  *) sed -n '2,7p' "$0"; exit 1 ;;
esac
