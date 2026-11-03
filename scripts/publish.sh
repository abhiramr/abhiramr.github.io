#!/usr/bin/env bash
# Publish a post: flip it out of draft, commit, and push.
# Pushing to master triggers the GitHub Action that builds and deploys the site.
#
#   ./scripts/publish.sh <slug>                 (looks in content/blog)
#   ./scripts/publish.sh <slug> security-notebook
#   ./scripts/publish.sh content/blog/my-post/index.md
#
# Shows what will be committed and asks before pushing.

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HUGO_DIR="$ROOT_DIR/hugo-site"

if [ "$#" -lt 1 ]; then
  echo "Usage: $0 <slug> [section]   |   $0 <path-to-index.md>" >&2
  exit 1
fi

ARG="$1"
SECTION="${2:-blog}"

# Resolve the post's index.md, whether given a slug or a path.
if [ -f "$ARG" ]; then
  FILE="$ARG"
elif [ -f "$HUGO_DIR/content/$SECTION/$ARG/index.md" ]; then
  FILE="$HUGO_DIR/content/$SECTION/$ARG/index.md"
elif [ -f "$HUGO_DIR/content/$SECTION/$ARG.md" ]; then
  FILE="$HUGO_DIR/content/$SECTION/$ARG.md"
else
  echo "Can't find that post. Looked for a slug in content/$SECTION or a direct path." >&2
  exit 1
fi

POST_DIR="$(dirname "$FILE")"
TITLE="$(sed -n -E 's/^title:[[:space:]]*"?([^"]*)"?[[:space:]]*$/\1/p' "$FILE" | head -1)"

# Flip draft: true -> false (leave already-published posts alone).
if grep -qE '^draft:[[:space:]]*true' "$FILE"; then
  sed -i '' -E 's/^draft:[[:space:]]*true/draft: false/' "$FILE"
  echo "Marked as published (draft: false)."
else
  echo "Already out of draft — committing your latest changes."
fi

cd "$ROOT_DIR"

# Stage the whole post folder (text + any images sitting beside it).
git add "$POST_DIR"

if git diff --cached --quiet; then
  echo "Nothing to commit — no changes staged." >&2
  exit 0
fi

echo
echo "About to commit and push:"
git --no-pager diff --cached --stat
echo
printf 'Push to master and deploy? [y/N] '
read -r REPLY
case "$REPLY" in
  y|Y|yes|Yes) ;;
  *) echo "Left it staged, not pushed. Commit yourself when ready."; exit 0 ;;
esac

git commit -m "Publish: ${TITLE:-$(basename "$POST_DIR")}"
git push origin HEAD
echo "Pushed. The site will rebuild in a minute or two."
