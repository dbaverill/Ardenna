#!/bin/bash
# Creates small JPEG thumbnails (max 800px on the long side) for every photo
# in images/, written to images/thumbs/<original filename>.jpg.
# Skips files whose thumbnail already exists. Requires macOS sips (reads HEIC too).
set -u
cd "$(dirname "$0")/.." || exit 1
mkdir -p images/thumbs
for f in images/*; do
  [ -f "$f" ] || continue
  name=$(basename "$f")
  case "$name" in *.png|*.PNG|*.jpg|*.JPG|*.jpeg|*.JPEG|*.heic|*.HEIC|*.webp) ;; *) continue ;; esac
  case "$name" in shearwater-logo.png) continue ;; esac
  out="images/thumbs/$name.jpg"
  [ -f "$out" ] && continue
  if sips -s format jpeg -s formatOptions 80 -Z 800 "$f" --out "$out" >/dev/null 2>&1; then
    echo "ok   $name"
  else
    echo "FAIL $name"
  fi
done
