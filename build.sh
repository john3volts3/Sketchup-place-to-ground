#!/bin/bash
# Build the .rbz extension package

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="$SCRIPT_DIR/src"
DIST_DIR="$SCRIPT_DIR/dist"

mkdir -p "$DIST_DIR"

RBZ_PATH="$DIST_DIR/place_to_ground.rbz"
rm -f "$RBZ_PATH"

# Convert Unix paths to Windows paths for PowerShell
WIN_SRC=$(cygpath -w "$SRC_DIR" 2>/dev/null || echo "$SRC_DIR" | sed 's|^/\([a-zA-Z]\)/|\1:\\|;s|/|\\|g')
ZIP_PATH="$DIST_DIR/place_to_ground.zip"
WIN_ZIP=$(cygpath -w "$ZIP_PATH" 2>/dev/null || echo "$ZIP_PATH" | sed 's|^/\([a-zA-Z]\)/|\1:\\|;s|/|\\|g')
rm -f "$ZIP_PATH"

powershell.exe -NoProfile -Command "Compress-Archive -Path '${WIN_SRC}\\place_to_ground.rb','${WIN_SRC}\\place_to_ground' -DestinationPath '${WIN_ZIP}' -Force"

mv "$ZIP_PATH" "$RBZ_PATH"

echo "Built: $RBZ_PATH"
