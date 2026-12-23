#!/usr/bin/env bash
# Render static/og.png and static/apple-touch-icon.png from static/logo.svg with headless Chrome.
set -euo pipefail
cd "$(dirname "$0")"
chrome=${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}
shot() {
  "$chrome" --headless --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
    --virtual-time-budget=5000 --window-size="$2" --screenshot="$PWD/../static/$3" "file://$PWD/$1"
}
shot og.html 1200,630 og.png
shot icon.html 180,180 apple-touch-icon.png
