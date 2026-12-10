#!/bin/bash
# PreToolUse hook on Bash: refuses `gh pr merge` when the PR head is not the commit the branch's last review round read
# (vault projects/*/tech/<branch>/review-round-N.md, its `Commit:` line) and no approval was given on that head.
# MERGE_GATE_REASON='<why>' gh pr merge … merges anyway and posts the reason on the PR.
INPUT=$(cat)
[ "$(jq -r '.tool_name' <<<"$INPUT")" = Bash ] || exit 0
CMD=$(jq -r '.tool_input.command // ""' <<<"$INPUT")
SEGMENT="(^|[;&|(\`] *)(cd +[^;&|]+|([A-Z_]+=('[^']*'|\"[^\"]*\"|[^ ]+) +)*gh +pr +merge\\b[^;&|)\`]*)"
MERGE=$(grep -oE "$SEGMENT" <<<"$CMD" | sed -E 's/^[;&|(`] *//' | awk '/^cd /{cd=$0} / *gh +pr +merge/{print cd; print; exit}')
grep -qE 'gh +pr +merge' <<<"$MERGE" || exit 0
cd "$(jq -r '.cwd // "."' <<<"$INPUT")" 2>/dev/null || exit 0
CD=$(head -1 <<<"$MERGE" | sed -nE '/^cd /{s/^cd +//; s/ +$//; p}')
[ -n "$CD" ] && { cd "${CD/#\~/$HOME}" 2>/dev/null || exit 0; }

mapfile -t ARGS < <(tail -1 <<<"$MERGE" | sed -E 's/^.*gh +pr +merge//' | xargs printf '%s\n' 2>/dev/null) || exit 0
SELECTOR="" REPO=()
for ((i = 0; i < ${#ARGS[@]}; i++)); do
  case "${ARGS[i]}" in
    -R | --repo) REPO=(-R "${ARGS[i + 1]}"); i=$((i + 1)) ;;
    --repo=* | -R?*) REPO=(-R "$(sed -E 's/^(--repo=|-R)//' <<<"${ARGS[i]}")") ;;
    -t | --subject | -b | --body | -F | --body-file | -A | --author-email | --match-head-commit) i=$((i + 1)) ;;
    -*) ;;
    *) [ -z "$SELECTOR" ] && SELECTOR=${ARGS[i]} ;;
  esac
done

PR=$(timeout 10 gh pr view $SELECTOR "${REPO[@]}" --json number,url,headRefName,headRefOid 2>/dev/null) || exit 0
read -r NUMBER URL BRANCH HEAD < <(jq -r '"\(.number) \(.url) \(.headRefName) \(.headRefOid)"' <<<"$PR")
VAULT=${MERGE_GATE_VAULT:-$HOME/Documents/mylife_in_a_vault}
ROUND=$(for f in "$VAULT"/projects/*/tech/"${BRANCH#*/}"/review-round-*.md; do [ -e "$f" ] && printf '%s %s\n' "$(grep -oE '[0-9]+\.md$' <<<"$f" | tr -d .md)" "$f"; done | sort -n | tail -1 | cut -d' ' -f2-)
[ -n "$ROUND" ] || exit 0
REVIEWED=$(sed -nE '/Commit:/{s/.*Commit:[^0-9a-f]*([0-9a-f]{7,40}).*/\1/p;q}' "$ROUND")
[ -n "$REVIEWED" ] || exit 0
[[ $HEAD == "$REVIEWED"* ]] && exit 0

NWO=$(sed -E 's#https://github.com/([^/]+/[^/]+)/pull/.*#\1#' <<<"$URL")
APPROVED=$(timeout 10 gh api "repos/$NWO/pulls/$NUMBER/reviews" --paginate \
  -q ".[] | select(.state == \"APPROVED\" and .commit_id == \"$HEAD\") | .id" 2>/dev/null) || exit 0
[ -n "$APPROVED" ] && exit 0

REASON=$(grep -oE "(^|[;&|(] *)MERGE_GATE_REASON=('[^']*'|\"[^\"]*\"|[^ ]+)" <<<"$CMD" | head -1 | sed -E 's/^[;&|(] *//' | cut -d= -f2- | sed -E "s/^['\"]//; s/['\"]$//")
if [ -n "$REASON" ]; then
  timeout 10 gh pr comment "$URL" --body "Merged past the review check: head \`${HEAD:0:7}\` is not \`${REVIEWED:0:7}\`, the commit the last review round read. Reason: $REASON" >/dev/null 2>&1
  exit 0
fi

printf 'BLOCKED by ~/.claude/hooks/merge-gate.sh: PR #%s head %s is not %s, the commit %s read, and no approval was given on that head. Run a review round on %s..%s, or merge with MERGE_GATE_REASON='"'"'<why>'"'"' gh pr merge …: the reason is posted on the PR.\n' \
  "$NUMBER" "${HEAD:0:7}" "${REVIEWED:0:7}" "$ROUND" "${REVIEWED:0:7}" "${HEAD:0:7}" >&2
exit 2
