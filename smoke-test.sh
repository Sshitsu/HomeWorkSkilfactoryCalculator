#!/usr/bin/env bash
set -euo pipefail
out=$(printf '12\n+\n8\n*\n3\ns\n' | docker run --rm -i "$1")
printf '%s\n' "$out"
results=$(printf '%s\n' "$out" | sed -n 's/.*Result: //p')
test "$results" = $'20\n60'
