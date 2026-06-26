#!/bin/bash
# Check MiniProjectiveInjective compilation
set -euo pipefail
echo "Checking MiniProjectiveInjective..."
cd "$(dirname "$0")/.."
lake build "$@"
echo "MiniProjectiveInjective check complete."
