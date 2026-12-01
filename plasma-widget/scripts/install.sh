#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PACKAGE_DIR="$PROJECT_DIR/package"

if ! command -v kpackagetool6 >/dev/null 2>&1; then
  echo "kpackagetool6 was not found. Install the KDE Plasma SDK tools first."
  echo "On Fedora, try: sudo dnf install plasma-sdk"
  exit 1
fi

kpackagetool6 --type Plasma/Applet --install "$PACKAGE_DIR"
echo
echo "ORBIT has been installed for your user."
echo "Add it from Desktop right-click > Add Widgets > ORBIT World Clock."
echo "For a standalone test window, run: plasmawindowed com.samuelmifta.orbit"
