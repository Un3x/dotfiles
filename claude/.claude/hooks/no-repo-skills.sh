#!/usr/bin/env bash
# PreToolUse hook on Skill: refuses the simplifions-* repo skills, written for Dorine; Thomas's sessions use ~/.claude/skills.
skill=$(jq -r '.tool_input.skill // empty')
case "$skill" in
  simplifions-*)
    global=${skill#simplifions-}
    if [ -f "$HOME/.claude/skills/$global/SKILL.md" ]; then
      instead="use our skill $global (~/.claude/skills) instead"
    else
      instead="we have no skill $global: go on with our own skills in ~/.claude/skills, the work skill routes the task"
    fi
    jq -n --arg s "$skill" --arg i "$instead" '{hookSpecificOutput: {hookEventName: "PreToolUse", permissionDecision: "deny", permissionDecisionReason: ("\($s) is the repo skill written for Dorine. In Thomas'"'"'s sessions, \($i).")}}'
    ;;
esac
