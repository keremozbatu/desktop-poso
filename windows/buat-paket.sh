#!/usr/bin/env bash
# Membuat ZIP paket Lively dari file HTML utama. Jalankan dari folder repo.
set -euo pipefail
SRC="$(ls "Desktop Pixel Kamar Poso v"*.html | sort | tail -1)"
VER="$(echo "$SRC" | sed -E 's/.* (v[0-9]+) ([0-9-]+)\.html/\1 \2/')"
OUT="windows/Paket Kamar Pixel Poso ${VER}.zip"
TMP="$(mktemp -d)"
cp "$SRC" "$TMP/index.html"
cp -r windows/paket/. "$TMP/"
rm -f windows/Paket\ Kamar\ Pixel\ Poso\ *.zip
(cd "$TMP" && zip -qr -X "$OLDPWD/$OUT" .)
rm -rf "$TMP"
echo "$OUT"
