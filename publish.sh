#!/usr/bin/env bash
# Publish: force-push dist/ to the gh-pages branch.
# Needs: GITHUB_TOKEN and GITHUB_REPO (e.g. "your-user/my-site") in the environment.
set -euo pipefail
cd "$(dirname "$0")"

: "${GITHUB_TOKEN:?Set GITHUB_TOKEN}"
: "${GITHUB_REPO:?Set GITHUB_REPO, e.g. your-user/my-site}"
[ -f dist/index.html ] || { echo "Run ./build.sh first"; exit 1; }

cd dist
rm -rf .git
git init -q -b gh-pages
git add -A
git -c user.name="ci-bot" -c user.email="ci-bot@users.noreply.github.com" commit -qm "Publish $(date -u +%F_%T)"
git push -qf "https://x-access-token:${GITHUB_TOKEN}@github.com/${GITHUB_REPO}.git" gh-pages
rm -rf .git
echo "Published to https://${GITHUB_REPO%%/*}.github.io/${GITHUB_REPO#*/}/"
