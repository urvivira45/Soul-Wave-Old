#!/bin/bash
# Keep the product photography on GitHub, versioned.
#
# The uploads folder is the one part of the shop that is neither code nor
# database: every product photo, every image in an Elementor page. GitHub
# holds the code and MilesWeb holds a rolling week of everything. This gives
# the photos a third home that is off the server, off the laptop, and keeps
# every version.
#
# It is 31MB today, 306 files, which is nothing for a git repository.
#
# ONE CAVEAT, worth understanding before you start: git keeps every version
# of every file forever. Text diffs are tiny, but a replaced photo stores the
# whole new copy. At this size that does not matter. If the folder ever grows
# past a gigabyte, stop using this and rely on the dated backups instead,
# because a git repository cannot easily be made smaller afterwards.
#
# FIRST RUN: create an empty private repo named soulwave-assets on GitHub,
# then run this. After that, run it whenever photos change.

set -euo pipefail

HOST="soulwave1@45.199.139.29"
REMOTE="/var/www/a14d4a77-33a0-4077-a7c3-36d89e1b442c/public_html/wp-content/uploads/"
LOCAL="/Applications/Soul Wave Assets"
REPO="git@github.com:urvivira45/soulwave-assets.git"

if [ ! -d "$LOCAL/.git" ]; then
  echo "Setting up $LOCAL for the first time..."
  mkdir -p "$LOCAL"
  cd "$LOCAL"
  git init -q -b main
  git remote add origin "$REPO"
  cat > .gitignore <<'GI'
.DS_Store
._*
GI
  cat > README.md <<'RM'
# Soul Wave assets

Every product photo and page image from soulwave.co.in, pulled from the live
server's `wp-content/uploads`.

This is a copy, not the original. The live site is the source of truth. To
refresh it, run `tools/sync-uploads-to-github.sh` in the Soul Wave Landing
Page folder.

WordPress generates several sized copies of each image, so the file count is
larger than the number of photographs.
RM
  git add -A && git commit -qm "Start the asset repository" || true
fi

cd "$LOCAL"
echo "Pulling uploads from the live site..."
rsync -az --delete --exclude '._*' --exclude '.DS_Store' \
  --exclude '.git' --exclude '.gitignore' --exclude 'README.md' \
  -e ssh "$HOST:$REMOTE" "$LOCAL/"

CHANGED="$(git status --porcelain | wc -l | tr -d ' ')"
if [ "$CHANGED" = "0" ]; then
  echo "No photo changes since last time. Nothing to push."
  exit 0
fi

echo "$CHANGED file(s) changed."
git add -A
git commit -qm "Photos as of $(date '+%d %B %Y, %H:%M')"
git push -q origin main
echo "Pushed. $(find . -type f -not -path './.git/*' | wc -l | tr -d ' ') files, $(du -sh . | cut -f1) total."
