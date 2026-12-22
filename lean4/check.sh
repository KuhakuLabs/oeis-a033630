#!/bin/sh
# Direct imports only Std, so the Lean compiler can check it in memory.
set -eu
cd "$(dirname "$0")"
lean --version
echo "Checking Direct.lean"
lean -DwarningAsError=true Direct.lean
