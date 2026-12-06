#!/usr/bin/env bash
set -euo pipefail

# Reconstruct the checked-in static-site archive and publish its contents.
rm -rf public
mkdir -p public
cat parts/part-*.b64 | base64 -d | tar -xz -C public --strip-components=1

test -f public/index.html
test -f public/assets/site.css
test -f public/assets/site.js
echo "Eco Codex static site assembled successfully."
