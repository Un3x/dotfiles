#!/bin/bash
# Publishes the full local report of a review on a public repo at https://review.comes.sh, and prints its URL. On a private repo it prints nothing and exits 0; any failure exits non-zero with its reason on stderr.
# Usage: publish.sh <local report.md> <PR URL> [repo checkout]
set -euo pipefail
REPORT=$1 URL=$2 CHECKOUT=${3:-$(git rev-parse --show-toplevel 2>/dev/null || true)}
[[ $URL =~ github\.com/([^/]+)/([^/]+)/pull/([0-9]+) ]] || { echo "not a PR URL: $URL" >&2; exit 1; }
OWNER=${BASH_REMATCH[1]} REPO=${BASH_REMATCH[2]} NUMBER=${BASH_REMATCH[3]}
PR=https://github.com/$OWNER/$REPO/pull/$NUMBER
VISIBILITY=$(gh api "repos/$OWNER/$REPO" -q .visibility) || { echo "cannot read the visibility of $OWNER/$REPO" >&2; exit 1; }
[ "$VISIBILITY" = public ] || exit 0
SHA=$(head -3 "$REPORT" | grep -m1 -oP '/commits?/\K[0-9a-f]{7}') || { echo "no commit link in the header of $REPORT" >&2; exit 1; }
NAME=$(echo "$OWNER-$REPO-$NUMBER-$SHA-$(date +%H%M%S)" | tr 'A-Z' 'a-z')
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
# The page is public: repo paths become relative, then any other local path or capture blocks the publish.
sed -E -e "${CHECKOUT:+s#$CHECKOUT/##g}" -e 's#/home/[^/]+/[^ |)`]*/worktrees/[^/ |)`]+/##g' \
  -e 's# · Capture ?: [^·|]*##g' -e '/^[[:space:]-]*Capture ?:/d' "$REPORT" > "$TMP/$NAME.md"
if LEAK=$(grep -nE '/tmp/|/home/|~/|\$HOME|/Users/|/root/|Capture ?:' "$TMP/$NAME.md"); then
  echo "local path left, nothing published:" >&2; echo "$LEAK" >&2; exit 1
fi
TITLE=$(head -1 "$TMP/$NAME.md" | sed 's/^#* *//; s/&/\&amp;/g; s/</\&lt;/g')
{
  printf '<!DOCTYPE html>\n<html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">\n'
  printf '<meta name="robots" content="noindex"><title>%s</title><link rel="stylesheet" href="/style.css"></head>\n<body><main>\n' "$TITLE"
  printf '<p><a href="%s">%s/%s#%s</a> · <a href="%s.md">markdown</a></p>\n' "$PR" "$OWNER" "$REPO" "$NUMBER" "$NAME"
  gh api markdown -f text="$(cat "$TMP/$NAME.md")" -f mode=gfm -f context="$OWNER/$REPO"
  printf '</main></body></html>\n'
} > "$TMP/$NAME.html"
DEST=Project/caddy/review
if [ "$(hostname)" = vps ]; then cp "$TMP/$NAME".{md,html} "$HOME/$DEST/"; else scp -q "$TMP/$NAME".{md,html} "vps:$DEST/"; fi
echo "https://review.comes.sh/$NAME"
