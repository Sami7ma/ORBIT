#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
DIST_DIR="$PROJECT_DIR/dist"
VERSION="$(python3 -c 'import json; print(json.load(open("'"$PROJECT_DIR"'/package/metadata.json", encoding="utf-8"))["KPlugin"]["Version"])')"

mkdir -p "$DIST_DIR"

if ! command -v zip >/dev/null 2>&1; then
  echo "zip is required to build the distributable .plasmoid file."
  exit 1
fi

OUTPUT="$DIST_DIR/orbit-plasma6-${VERSION}.plasmoid"
rm -f "$OUTPUT"
(
  cd "$PROJECT_DIR/package"
  zip -qr "$OUTPUT" .
)

if command -v sha256sum >/dev/null 2>&1; then
  (
    cd "$DIST_DIR"
    sha256sum "orbit-plasma6-${VERSION}.plasmoid" > "orbit-plasma6-${VERSION}.plasmoid.sha256"
  )
fi

echo "Built: $OUTPUT"
