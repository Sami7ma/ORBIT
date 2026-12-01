#!/usr/bin/env bash
set -euo pipefail

if ! command -v kpackagetool6 >/dev/null 2>&1; then
  echo "kpackagetool6 was not found. Install the KDE Plasma SDK tools first."
  exit 1
fi

kpackagetool6 --type Plasma/Applet --remove com.samuelmifta.orbit
