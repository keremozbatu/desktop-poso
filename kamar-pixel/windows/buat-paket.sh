#!/usr/bin/env bash
# Membuat ZIP paket Lively dari file HTML utama. Bisa dijalankan dari folder mana saja.
# Memakai `zip` bila ada; kalau tidak (mis. Git Bash di Windows), memakai Python.
set -euo pipefail
cd "$(dirname "$0")/.."   # folder kamar-pixel/
SRC="$(ls "Desktop Pixel Kamar Poso v"*.html | sort | tail -1)"
VER="$(echo "$SRC" | sed -E 's/.* (v[0-9]+) ([0-9-]+)\.html/\1 \2/')"
OUT="windows/Paket Kamar Pixel Poso ${VER}.zip"
TMP="$(mktemp -d)"
cp "$SRC" "$TMP/index.html"
cp -r windows/paket/. "$TMP/"
rm -f windows/Paket\ Kamar\ Pixel\ Poso\ *.zip
if command -v zip >/dev/null 2>&1; then
  (cd "$TMP" && zip -qr -X "$OLDPWD/$OUT" .)
else
  PY="$(command -v python3 || command -v python)"
  "$PY" -I - "$TMP" "$OUT" <<'EOF'
import os, sys, zipfile
src, out = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as z:
    for root, dirs, files in os.walk(src):
        dirs.sort()
        for f in sorted(files):
            p = os.path.join(root, f)
            z.write(p, os.path.relpath(p, src).replace(os.sep, '/'))
EOF
fi
rm -rf "$TMP"
echo "$OUT"
