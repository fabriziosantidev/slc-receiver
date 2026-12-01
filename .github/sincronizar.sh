#!/bin/bash
# Leaves this repository's tree holding the candidate receiver: every file the candidate tracks,
# and nothing else beyond this repository's own README, LICENSE and .github.
# Usage: sincronizar.sh <candidate checkout> <this repository's checkout>
set -euo pipefail
cand=$1; prod=$2
keep='^(README\.md|LICENSE|\.gitignore|\.github/)'
grep -q "RX_VERSION = '[0-9.]*'" "$cand/index.html" || { echo "the candidate has no index.html with a receiver version"; exit 1; }
git -C "$prod" ls-files | grep -v -E "$keep" | while read -r f; do rm -f "$prod/$f"; done
git -C "$cand" ls-files | grep -v -E "$keep" | while read -r f; do
  mkdir -p "$prod/$(dirname "$f")"
  cp "$cand/$f" "$prod/$f"
done
git -C "$prod" add -A
