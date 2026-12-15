#!/usr/bin/env bash
# PreToolUse hook on Skill: refuses the simplifions-* repo skills, written for Dorine; Thomas's sessions use ~/.claude/skills.
skill=$(jq -r '.tool_input.skill // empty')
case "$skill" in
  simplifions-*)
    jq -n --arg s "$skill" --arg g "${skill#simplifions-}" '{hookSpecificOutput: {hookEventName: "PreToolUse", permissionDecision: "deny", permissionDecisionReason: ("\($s) is the repo skill written for Dorine. In Thomas'"'"'s sessions use our skill \($g) (~/.claude/skills) instead.")}}'
    ;;
esac
