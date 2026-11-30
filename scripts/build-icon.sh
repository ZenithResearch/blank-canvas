#!/bin/zsh
set -euo pipefail

PROJECT_DIR="${0:A:h:h}"
SOURCE="$PROJECT_DIR/Resources/BlankCanvasIcon.png"
WORK_DIR="$PROJECT_DIR/build/icon"
ICONSET="$WORK_DIR/BlankCanvasIcon.iconset"
OUTPUT="$PROJECT_DIR/Resources/BlankCanvasIcon.icns"

mkdir -p "$ICONSET"

for size in 16 32 128 256 512; do
  sips -z "$size" "$size" "$SOURCE" --out "$ICONSET/icon_${size}x${size}.png" >/dev/null
  double=$((size * 2))
  sips -z "$double" "$double" "$SOURCE" --out "$ICONSET/icon_${size}x${size}@2x.png" >/dev/null
done

iconutil -c icns "$ICONSET" -o "$OUTPUT"
echo "$OUTPUT"

