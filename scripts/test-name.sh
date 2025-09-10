#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 \"<TEST_NAME_PATTERN>\""
  echo "Example: $0 \"Counter increments smoke test\""
  exit 2
fi

NAME="$1"
exec flutter test --plain-name "$NAME"

