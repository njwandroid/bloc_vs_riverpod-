#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <DEVICE_ID>"
  echo "Hint: list devices with: make devices"
  exit 2
fi

DEVICE_ID="$1"
exec flutter run -d "$DEVICE_ID"

