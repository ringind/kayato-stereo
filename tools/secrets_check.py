#!/usr/bin/env python3
"""Looks at the secrets for signing and notarizing before a Mac is asked for. The logs are public: it says what kind of thing is wrong,
never what a secret contains."""
import base64, binascii, json, os, re, subprocess, sys, tempfile, time, urllib.error, urllib.request

NAMES = ["DEVELOPER_ID_P12", "DEVELOPER_ID_PASSWORD", "ASC_KEY", "ASC_KEY_ID", "ASC_ISSUER_ID"]
bad = []


def wrong(name, text):
    bad.append(name)
    print(f"::error::{name} {text}")


def openssl(*args, data=None, env=None):
    return subprocess.run(["openssl", *args], input=data, capture_output=True, env={**os.environ, **(env or {})})


def certificate(text, password):
    name = "DEVELOPER_ID_P12"
    whole = "It has to be the whole content of DEVELOPER_ID_P12.txt, one line of several thousand characters"
    if "-----BEGIN" in text: return wrong(name, f"is a PEM text (a key, a request or a certificate). {whole}")
    if ".txt" in text or ".p12" in text: return wrong(name, f"holds the name of a file, not its content. {whole}")
    try: raw = base64.b64decode("".join(text.split()), validate=True)
    except (binascii.Error, ValueError): return wrong(name, f"is not base64 text ({len(text)} characters). {whole}")
    if raw[:2] != b"\x30\x82": return wrong(name, f"is something else than a certificate with its key ({len(text)} characters). {whole}")
    size = int.from_bytes(raw[2:4], "big") + 4
    if len(raw) < size: return wrong(name, f"is not complete ({len(raw)} of {size} bytes). {whole}")
    if raw[4:7] != b"\x02\x01\x03": return wrong(name, f"is a certificate without its key (the .cer file). {whole}")
    with tempfile.NamedTemporaryFile() as f:
        f.write(raw); f.flush()
        for old in (["-legacy"], []):
            r = openssl("pkcs12", *old, "-in", f.name, "-passin", "env:PASS", "-nokeys", "-clcerts", env={"PASS": password})
            if r.returncode == 0: break
    if r.returncode: return wrong("DEVELOPER_ID_PASSWORD", "does not open the certificate. It has to be the whole content of DEVELOPER_ID_PASSWORD.txt from the same run")
    who = openssl("x509", "-noout", "-subject", data=r.stdout).stdout
    if b"Developer ID Application" not in who: return wrong(name, "is a certificate of another type than Developer ID Application")
    if openssl("x509", "-noout", "-checkend", "0", data=r.stdout).returncode: return wrong(name, "has run out")
    print("The certificate and its password fit")


def apple(key, number, issuer):
    if "-----BEGIN PRIVATE KEY-----" not in key: return wrong("ASC_KEY", "is not the whole text of the .p8 file, with its first and last line")
    if not re.fullmatch(r"[A-Z0-9]{10}", number): return wrong("ASC_KEY_ID", "is not a key's number (10 letters and digits)")
    if not re.fullmatch(r"[0-9a-f-]{36}", issuer.lower()): return wrong("ASC_ISSUER_ID", "is not an issuer's number (36 characters with dashes)")
    b64 = lambda b: base64.urlsafe_b64encode(b).rstrip(b"=")
    now = int(time.time())
    text = b64(json.dumps({"alg": "ES256", "kid": number, "typ": "JWT"}).encode()) + b"." + b64(json.dumps({"iss": issuer, "iat": now, "exp": now + 600, "aud": "appstoreconnect-v1"}).encode())
    with tempfile.NamedTemporaryFile() as f:
        f.write(key.encode() + b"\n"); f.flush()
        der = openssl("dgst", "-sha256", "-sign", f.name, data=text).stdout
    if not der: return wrong("ASC_KEY", "cannot sign: its text is damaged")
    out, at = b"", 2
    for _ in range(2):
        n = der[at + 1]; out += der[at + 2:at + 2 + n].lstrip(b"\0").rjust(32, b"\0"); at += 2 + n
    ask = urllib.request.Request("https://appstoreconnect.apple.com/notary/v2/submissions", headers={"Authorization": "Bearer " + (text + b"." + b64(out)).decode()})
    try:
        with urllib.request.urlopen(ask, timeout=30): print("Apple's notary service knows the key")
    except urllib.error.HTTPError as e:
        if e.code == 401: wrong("ASC_KEY", "is refused by Apple (401). ASC_KEY, ASC_KEY_ID and ASC_ISSUER_ID have to belong together, and the key must not be revoked")
        elif e.code == 403: wrong("ASC_KEY", "may not notarize (403). Often a new agreement waits for the account holder at developer.apple.com, or the key's role is too small")
        else: print(f"::warning::Apple's notary service answers {e.code}")
    except OSError: print("::warning::Apple's notary service cannot be reached")


have = {n: os.environ.get(n, "").strip() for n in NAMES}
if not have["DEVELOPER_ID_P12"]:
    print("::notice::No Developer ID certificate: the app will be signed ad hoc and not notarized"); sys.exit()
for n in NAMES:
    if not have[n]: wrong(n, "is missing")
if have["DEVELOPER_ID_PASSWORD"]: certificate(have["DEVELOPER_ID_P12"], have["DEVELOPER_ID_PASSWORD"])
if have["ASC_KEY"] and have["ASC_KEY_ID"] and have["ASC_ISSUER_ID"]: apple(have["ASC_KEY"], have["ASC_KEY_ID"], have["ASC_ISSUER_ID"])
sys.exit(1 if bad else 0)
