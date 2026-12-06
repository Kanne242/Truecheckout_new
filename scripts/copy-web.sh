#!/usr/bin/env bash
# Kopiert die Web-App (True Checkout) in einen Zielordner – Grundlage aller App-Builds.
set -euo pipefail
DEST="$1"; ROOT="$(cd "$(dirname "$0")/.." && pwd)"
rm -rf "$DEST"; mkdir -p "$DEST/fonts"
cp "$ROOT"/index.html "$ROOT"/sw.js "$ROOT"/manifest.webmanifest "$ROOT"/peerjs.min.js "$ROOT"/icon-*.png "$DEST"/
cp "$ROOT"/fonts/*.woff2 "$DEST/fonts/"
echo "Web-App nach $DEST kopiert"
