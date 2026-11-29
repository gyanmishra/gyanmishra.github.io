#!/usr/bin/env bash
# Build the site locally, commit all changes, push to GitHub, and wait for the deploy.
#
# Usage:
#   ./publish.sh "Describe what you changed"
#   ./publish.sh                      # uses a default message with today's date
set -euo pipefail

cd "$(dirname "$0")"

msg="${1:-Update site $(date +%Y-%m-%d)}"

# 1. Check the site still builds (catches broken frontmatter before it goes live).
if command -v pandoc >/dev/null 2>&1; then
  echo "Building site..."
  make -C markdown-site >/dev/null
else
  echo "pandoc not installed; skipping local build check (GitHub will still build it)."
fi

# 2. Stop if there is nothing to commit.
if [ -z "$(git status --porcelain)" ]; then
  echo "No changes to publish."
  exit 0
fi

echo "Changes to publish:"
git status --short

# 3. Commit and push. The larger buffer avoids HTTP 400 errors on bigger pushes (images, PDFs).
git add -A
git commit -q -m "$msg"
git -c http.postBuffer=157286400 push -q
echo "Pushed: $msg"

# 4. Wait for the GitHub Actions deploy, if the GitHub CLI is available.
if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
  echo "Waiting for deploy..."
  sleep 5
  run_id="$(gh run list --limit 1 --json databaseId --jq '.[0].databaseId')"
  if gh run watch "$run_id" --exit-status >/dev/null 2>&1; then
    echo "Live at https://gyanmishra.github.io"
  else
    echo "Deploy failed. See: gh run view $run_id --log-failed"
    exit 1
  fi
else
  echo "Check the deploy in the repository's Actions tab on GitHub."
fi
