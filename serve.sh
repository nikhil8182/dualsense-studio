#!/usr/bin/env bash
# DualSense Studio: local server (WebHID needs a secure context, i.e. localhost or https)
set -euo pipefail
cd "$(dirname "$0")"
PORT="${1:-8000}"
URL="http://localhost:${PORT}"
echo "DualSense Studio → ${URL}   (Ctrl-C to stop)"
( sleep 1; open "${URL}" 2>/dev/null || xdg-open "${URL}" 2>/dev/null || true ) &
exec python3 -m http.server "${PORT}"
