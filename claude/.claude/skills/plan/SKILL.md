---
name: plan
description: "Write or replan `.notes/<branch>/plan.md` for one issue in the project's tracker."
---

Plans one issue of the project's tracker ([`../tracker.md`](../tracker.md)), first plan or replan.

## Usage
- `/plan <issue>` - Create or replan the plan for that issue (ID or URL)

## Steps

1. Read [`../one-rule.md`](../one-rule.md). Every plan is measured against it; a plan that escalates complexity on its own is wrong even when it works.
2. Read the issue from the tracker → get the branch name → create or replan `.notes/<branch>/plan.md` in the format of [`plan-format.md`](plan-format.md).
3. Stop the moment the plan has questions or a flag — do NOT guess on ambiguity. Done when the plan is ready, its questions are written in it, or the issue goes back to `/challenge`.

## Output

Questions or flag: show them, so the user can answer inline.
Ready: the branch name and a copy-pasteable `/ship-issue <issue>` line. In the same turn, file it in the app. With an app to-do: `attach` the plan (kind « Plan », key `plan`), then `ask` on the to-do (`todo_id`); without one: `ask` on the project's category (`category_id`), the plan as the need's `body`. The need, key `plan`, is a read need « Plan prêt »; at level 3, a decision « Approuver le plan ? » instead.
Back to `/challenge` (several stories, or a screen with no mockup): why, and the `/challenge <issue>` line; no `plan.md`.
