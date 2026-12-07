#!/bin/bash
# Publishes the full local report of a review on a public repo at https://review.comes.sh, and prints its URL. On a private repo it prints nothing.
# Usage: publish.sh <local report.md> <PR URL>
set -euo pipefail
REPORT=$1 URL=$2
[[ $URL =~ github\.com/([^/]+)/([^/]+)/pull/([0-9]+) ]] || { echo "not a PR URL: $URL" >&2; exit 1; }
OWNER=${BASH_REMATCH[1]} REPO=${BASH_REMATCH[2]} NUMBER=${BASH_REMATCH[3]}
[ "$(gh api "repos/$OWNER/$REPO" -q .visibility)" = public ] || exit 0
SHA=$(grep -m1 -oP 'Head: \K[0-9a-f]{7}' "$REPORT")
NAME=$(echo "$OWNER-$REPO-$NUMBER-$SHA" | tr 'A-Z' 'a-z')
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
# The page is public: no path outside the repo, no local capture.
grep -v '^Capture:\|· Capture:' "$REPORT" | sed -E 's#(~|/home/[^/ ]+)/[^ )`]*#(local file)#g' > "$TMP/$NAME.md"
TITLE=$(head -1 "$TMP/$NAME.md" | sed 's/^#* *//; s/&/\&amp;/g; s/</\&lt;/g')
{
  printf '<!DOCTYPE html>\n<html lang="fr"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">\n'
  printf '<meta name="robots" content="noindex"><title>%s</title><link rel="stylesheet" href="/style.css"></head>\n<body><main>\n' "$TITLE"
  printf '<p><a href="%s">%s/%s#%s</a> · <a href="%s.md">markdown</a></p>\n' "$URL" "$OWNER" "$REPO" "$NUMBER" "$NAME"
  gh api markdown -f text="$(cat "$TMP/$NAME.md")" -f mode=gfm -f context="$OWNER/$REPO"
  printf '</main></body></html>\n'
} > "$TMP/$NAME.html"
DEST=Project/caddy/review
if [ "$(hostname)" = vps ]; then cp "$TMP/$NAME".{md,html} "$HOME/$DEST/"; else scp -q "$TMP/$NAME".{md,html} "vps:$DEST/"; fi
echo "https://review.comes.sh/$NAME"
