#!/usr/bin/env bash
set -euo pipefail
# Run from your local clone of rtuschkany/prebid-server (master).
REPO_DIR="${1:-.}"
PATCH="$(cd "$(dirname "$0")" && pwd)/connectad-pr4785-review-fixes.patch"
cd "$REPO_DIR"
git checkout master
git pull origin master
git am "$PATCH"
git push origin master
gh pr comment 4785 --repo prebid/prebid-server --body-file "$(dirname "$PATCH")/connectad-pr4785-review-reply.md"
gh pr edit 4785 --repo prebid/prebid-server --body-file "$(dirname "$PATCH")/connectad-pr4785-description.md" || true
echo "Done. PR: https://github.com/prebid/prebid-server/pull/4785"
