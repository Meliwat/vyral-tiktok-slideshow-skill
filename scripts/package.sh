#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIST="$ROOT/dist"
OUT="$DIST/tiktok-slideshow-command-center.zip"
PKG="$DIST/tiktok-slideshow-command-center"

rm -rf "$DIST"
mkdir -p "$PKG"

cp -R "$ROOT/skill/." "$PKG/"

cd "$DIST"
zip -r "$OUT" tiktok-slideshow-command-center -x "*.DS_Store"

echo "Wrote $OUT"
