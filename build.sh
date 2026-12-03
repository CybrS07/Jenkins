#!/usr/bin/env bash
# Build: copy site/ to dist/ and fail if any page or local link is missing.
set -euo pipefail
cd "$(dirname "$0")"

rm -rf dist
cp -r site dist

[ -f dist/index.html ] || { echo "ERROR: dist/index.html missing"; exit 1; }

# Check every local href/src in the HTML points to a real file.
status=0
for page in dist/*.html; do
  for ref in $(grep -oE '(href|src)="[^"#:]+"' "$page" | cut -d'"' -f2); do
    [ -e "dist/$ref" ] || { echo "ERROR: $page links to missing $ref"; status=1; }
  done
done
[ $status -eq 0 ] && echo "Build OK: $(ls dist | wc -l) files in dist/"
exit $status
