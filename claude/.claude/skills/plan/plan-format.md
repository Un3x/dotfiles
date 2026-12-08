# Plan format — one screen max

`.notes/<branch_name>/plan.md`, the prefix before `/` stripped from the branch name.

```markdown
# <ISSUE-ID> — <title>

<one-line restatement of the outcome>

Kind: fills <system> | new system | isolated — <why, one line>   ← one-rule.md § What are we building
Level: 1 | 2 | 3 — <the trigger that sets it>   ← one-rule.md § What level is it?
Model: sonnet — <why it is easy>   ← only for an easy issue, see below

## Diagram
<5-line ASCII of the flow: happy path + error path. So a reader grasps the change in a second — describe the design, never justify it.>

## Steps
1. <change>, or <failing test to write> → <change that makes it pass>
2. ...

## Size
~X lines, Y files, N commits in reading order   ← an estimate, not a cap: the PR's grain is `../slices.md`; the commits are the reviewer's path.

Entry points: <the routes, jobs or commands that reach the objects this plan changes>
Design: grid — ok | <finding> → <change in the steps>

## Questions          ← only if any; presence = has-questions
- ... → recommended: ...   ← decisions only, each with its recommended answer
Flag: ...             ← only if you believe simple is insufficient (one sentence)
```

- **A step gets a failing test only when the test carries intent from outside the code** ([`../red-green-commit.md`](../red-green-commit.md) § When a step gets a test): that step = failing test + the behavior change that makes it pass, together, and a test that is no unit test (CSS, JS) names its red: a system test, or a `/verify` check that fails before the change. Any other step is written `<change>` alone. A step that only removes dead code is written `remove <what>`, and a step that changes structure with behaviour unchanged (the preparatory refactor the kind calls for) `refactor <what>`. Never a trailing "add tests" step. Spike exception only if `/challenge` flagged it — note it in the plan.
- **Steps are vertical slices** ([`../slices.md`](../slices.md)). Each step leaves a behaviour observable end to end, through every layer it needs, never a layer alone: no "model" step then "controller" step then "view" step. A `remove` or `refactor` step is the only exception.
- **An issue that holds more than one story** (the one-sentence test of `../slices.md`) goes back to `/challenge` (its Split Granularity step): no `plan.md` is written, and the plan says so to the user.
- Explore the codebase before planning; plans reference real files.
- A screen with a mockup is built from the mockup: look at it (images, the mockup run) before writing the steps, and name it in the step. A difference from it goes under Questions, never a default component in its place. A screen the issue changes with no mockup goes back to `/challenge` (its Screen step): no `plan.md` is written, and the plan says so to the user.
- Facts are looked up, never put under Questions ([`../challenge/SKILL.md`](../challenge/SKILL.md) § Rules); only decisions go to the user.
- Lines with FIXME must be addressed when replanning.
- **`Model: sonnet`** only when the issue is easy: one slice, a pattern the code already has, no question open, no migration, auth, payment or secret. Any doubt: no line, the run stays on the main model. A cheaper run that costs more rounds costs more in the end; quality comes first (Thomas, 2026-12-08).

## Design check

After the steps are written, list on the `Entry points:` line every route, job or command that reaches the objects the plan changes (grep the callers, the routes file, the controllers). Behaviour that belongs to one of them cannot live in an object they share. Then walk [`../design-grid.md`](../design-grid.md) against the planned changes, and on a Rails app (`rails` in the `Gemfile`) the § Review Checklist of `~/.claude/skills/layered-rails/workflows/review.md`, with that skill's `SKILL.md` § Quick Start for the layers, § Pattern Catalog for where code goes and § Extraction Signals for callback scores. A finding changes the steps: it moves code to its owner, removes a second path, or adds the preparatory refactor the kind calls for (`../one-rule.md`). Record the result on the `Design:` line.

## Fresh-eyes check

At levels 2 and 3, before marking `ready`, spawn a subagent on `sonnet` with only the issue + draft plan: "Propose a design with half the moving parts, or the same behaviour owned by a different object." A smaller version of the same shape keeps a wrong owner; asking for another owner is what catches it. If it finds a simpler shape or a better owner, that becomes the plan. If its shape contradicts a rule (`../one-rule.md`, the project `CLAUDE.md`), never reject it on the rule alone: put the conflict under Questions, both shapes in one line each and the recommended one, and let the user decide. Exploration and fresh-eyes run on the smaller model on purpose (not for limits: to have the data before they bind); judgment stays on the main one.
