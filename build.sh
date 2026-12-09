#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"
mkdir -p public
cat munpilot-source.part-* | base64 -d > /tmp/munpilot-source.zip
unzip -q -o /tmp/munpilot-source.zip -d public
test -s public/index.html
test -s public/app.js
printf 'MUNPilot static files assembled in public/\n'
