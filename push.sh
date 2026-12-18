#!/bin/bash
# push.sh - upload your changes to GitHub automatically.
# Usage: ./push.sh "describe what you changed"

set -e

# Go to the folder this script is in (the project folder)
cd "$(dirname "$0")"

MESSAGE="$1"
if [ -z "$MESSAGE" ]; then
    MESSAGE="Update on $(date '+%Y-%m-%d %H:%M')"
fi

BRANCH=$(git branch --show-current)

echo ">> Changed files:"
git status --short

git add -A

if git diff --cached --quiet; then
    echo ">> Nothing new to commit."
else
    git commit -m "$MESSAGE"
    echo ">> Committed: $MESSAGE"
fi

# Get teammates' latest changes first (skipped on the very first push)
if git ls-remote --exit-code --heads origin "$BRANCH" > /dev/null 2>&1; then
    echo ">> Getting teammates' latest changes..."
    git pull --rebase origin "$BRANCH"
fi

echo ">> Pushing to GitHub ($BRANCH)..."
git push -u origin "$BRANCH"

echo ">> Done! Jenkins will deploy the new version within about a minute."
