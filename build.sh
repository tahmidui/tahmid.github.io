#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in
  preview)
    echo 'Open http://localhost:8000/portfolio/ and refresh after saving projects.json.'
    exec python3 -m http.server 8000 --bind 127.0.0.1
    ;;
  "") ;;
  *) echo 'Usage: ./build.sh [preview]' >&2; exit 1 ;;
esac

# Package static files for GitHub Pages without modifying the sources.
mkdir -p _site
rsync -r --exclude='.*' --exclude='/_site/' --exclude='*.py' \
  --exclude='/portfolio/README.md' ./ _site/
touch _site/.nojekyll
