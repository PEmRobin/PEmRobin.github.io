#!/bin/bash
# Publish the website: saves every change in this folder and sends it to GitHub.
# Usage (from Terminal):
#   ./publish.sh                         -> uses a default note with today's date
#   ./publish.sh "Added new paper"       -> uses your own note
set -e
cd "$(dirname "$0")"

if [ ! -d .git ]; then
  echo "This folder is not set up with git yet (see the one-time setup in README.md)."
  exit 1
fi

if [ -z "$(git status --porcelain)" ]; then
  echo "Nothing has changed since the last publish."
  exit 0
fi

echo "Files that changed:"
git status --short
echo

MSG="${1:-Update website ($(date +%Y-%m-%d))}"
git add -A
git commit -q -m "$MSG"
git push -q
echo
echo "Published: \"$MSG\""
echo "The live site updates within a minute or two."
