---
name: reproduce
description: "Reproduce a bug through the real app and post a verdict with its evidence. Use on a bug report or an error from Sentry, before anyone writes a ticket or a fix."
---

# reproduce

A report is a claim until the app shows it. Agents often patch a bug that is already fixed when nothing checks first; a reproduction that stops at « already fixed » or « not reproduced » is a ticket and a plan that never happen. Runs in the project lead session: it launches the app.

## Usage
- `/reproduce <report>` — the report is pasted text (email, Slack, Sentry event), a screenshot path, or an issue id or URL from the project's tracker ([`../tracker.md`](../tracker.md)).

## Steps

1. **Read the report** with [`report.md`](report.md): the symptom in one line, the role, the inputs, the screen or route, and the feature file of the verify map (`.claude/skills/verify-<app>/features/`, or `<app>-verify/features/`) it lands on. No matching file → the verdict is `could not verify: the map does not cover <screen>`, with the feature file drafted so the next run can.
2. **Look for an existing fix or decision**: `git log --since='6 weeks ago' -- <feature's files>` and `gh pr list --state open` searched with the report's words and the feature's files; then the past decisions on that behaviour, searched with the report's words: the tracker's cancelled issues (« search issues by words, any status ») and the taste logs (`~/Documents/mylife_in_a_vault/taste/log.md`, and `~/Documents/mylife_in_a_vault/projects/<name>/taste/log.md` when it exists, `<name>` the last folder of the path in `.claude/project-lead`). A commit, PR or decision that matches is read before anything is launched. A behaviour chosen on purpose is no bug: the run stops there and reports the decision to the user (its link, or the taste-log line and its date), with no verdict and no step 5 or 6. Done when you can say « nothing on main, open or decided touches this » or name the sha, PR or decision.
3. **Launch and drive** per the map: Launch, Doctor, Enter as the report's role, then the feature's drive, copied to `tmp/verify/reproduce-<slug>/` with the report's inputs in place of its own. **Twice.** Here the evidence is read, not only the result lines: step 4 needs it. A Sentry event replays as `report.md` says.
4. **Cross-check the state, read only**: the row, the file, the queue entry, the log line that the screen claims. Evidence under `tmp/verify/reproduce-<slug>/`: screenshots, the read-back, the log excerpt, the copied drive.
5. **Verdict**, exactly one: `reproduced` · `not reproduced` · `already fixed` (on main `<sha>` or PR #N) · `could not verify` (what was missing) · `flaky <n>/<m>`.
6. **Post it where the report lives**, shaped by [`comment.md`](comment.md): on the issue when one exists, the reporter's own words on whether it reproduced and how; otherwise to the user in the project lead session, and a `reproduced` or `flaky` bug with no ticket is filed in the Backlog without a go (`issue`, step 4). Done when the comment and the evidence file are both on the issue, or with the user when there is none. Then stop: no fix, no branch, no PR. A `reproduced` verdict hands the drive script to `/challenge` or `/plan` as the failing start.

## Rules

- Two runs before any verdict but `already fixed`; one run is not a reproduction.
- `could not verify` is an answer, not a failure to hide: it names what was missing (role, data, credential, map coverage).
- The comment carries no class names, no stack trace, no file paths; those live in the evidence attachment.
- Cleanup removes the instance and the scratch data, never the evidence.
