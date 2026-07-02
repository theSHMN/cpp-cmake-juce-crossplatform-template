
#!/bin/bash

set -e

MESSAGE="$1"

REMOTE="${2:-origin}"

if [ -z "$MESSAGE" ]; then

    echo "Usage: ./scripts/commit-push.sh \"Commit message\" [remote]"

    exit 1

fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

cd "$PROJECT_ROOT"

echo ""

echo "ArchTech_ABTester Git Commit and Push"

echo "Commit message: $MESSAGE"

echo ""

if [ -z "$(git status --porcelain)" ]; then

    echo "There are no changed files to commit."

    exit 0

fi

git status --short

git add --all

git commit -m "$MESSAGE"

BRANCH="$(git branch --show-current)"

if git rev-parse --abbrev-ref --symbolic-full-name "@{upstream}" > /dev/null 2>&1; then

    git push

else

    git push --set-upstream "$REMOTE" "$BRANCH"

fi

echo ""

echo "Commit and push completed successfully."

