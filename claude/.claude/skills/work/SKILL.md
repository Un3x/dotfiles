---
name: work
description: "Take a subject for this project and run it end to end: route a bug report, an issue or a command to reproduce, challenge, plan, ship, review or verify; judgment in this session, implementation in runs and subagents. Use when the user hands over a ticket or a report, or says go, do it, take care of it."
---

# work

The project lead session runs in the repo with the vault protocol and the project role injected at start (`~/.claude/hooks/project-lead.sh`, marker `.claude/project-lead`). It owns the vertical: what needs doing is decided here, done here when it is judgment, done by a run or a subagent when it is implementation. A run or a subagent gets the repo's `CLAUDE.md` only, never this session's role: the coder codes, the project lead decides.

## Routing

| Input | First step | Then |
| --- | --- | --- |
| a bug report: email, message, screenshot, Sentry event | `/reproduce`, in session | `reproduced` or `flaky` → ticket written with the `issue` skill → challenge; `already fixed` or `not reproduced` → answer the reporter, stop; a past decision → the user, stop |
| an issue with no command | `/challenge`, in session | `CHALLENGE: GO` → plan; `RESHAPE` or `DROP` → the user |
| an issue with the ask settled | `/plan`, in session | plan `ready` → level 3: the user approves → ship; levels 1 and 2 → ship; questions → the user |
| several issues at once (« ship them all ») | § Batch | one brief at the end |
| a plan cleared for ship (§ Human gates) | `/ship-issue <ISSUE>`, **one run per issue** (§ Following a run), prompt exactly `Run /ship-issue <ISSUE>` plus the decisions this session holds | PR opened and reviewed inside ship → merge per § Human gates |
| a PR to look at | `/review <url>`, fresh subagent | report relayed, quoted in its own language |
| a PR with a human review: ours reviewed by a teammate or the user, or a teammate's the user reviewed | `/learn <PR>`, in session | the kept rules applied, the ledger updated |
| the EA's Monday brief | do `~/.claude/skills/clean/SKILL.md` for `.notes/`, `/verify maintain` in a subagent, `/learn since <last Monday>` up to its step 5 | the outcomes and the table in the brief's Result |
| drift suspected in the verify map | `/verify maintain`, subagent | outcome in the check-in |
| a settled ask that ends in a PR, with no issue: an EA brief, a chore | one run follows `/ship-issue` with the ask in place of the issue and plan: worktree branch, tests where `red-green-commit.md` § When a step gets a test calls for one (else the proof the ask names), PR, review loop (`ship-issue/review-loop.md`); never in session | PR reviewed and fixed by that run → merge per § Human gates; one run owns the PR, so none leaves unreviewed |
| an explicit command | as given; one that opens a PR takes the row above | — |

## Human gates

The lead asks the teammate's review (`gh pr edit --add-reviewer`) when a run reports `shipped` with a clean loop and no question of the user waits on the PR; at the review cap, once the user has settled the open rows. Then once more after the last change of a batch (`commit` skill, `pull-request.md` § Reviewers).

The session never crosses these on its own: plan approval before ship at level 3 (`../one-rule.md` § What level is it?); at levels 1 and 2 the user reads the plan on the issue, with the code; merge by default, unless the repo's own merge rules (`REVIEW.md`, its `CLAUDE.md`) let an agent merge that PR: they are stronger than this default (a merge left to the user is filed on the app to-do as a decision « Merger <repo>#N ? », key `merge-<repo>-<N>`, the PR as `link`; a merge the agent does files nothing); `RESHAPE` or `DROP`; anything irreversible (force-push, migration on data, deploy, a message to a partner). An approval the user asks for (`gh pr review --approve`) waits one turn when a `critical` or `important` finding on that head is not fixed or answered on the PR, in the posted review or the local report: name each one to the user, and approve only on their answer, since they gave the word without the review in front of them. A PR whose last round left open rows, or that carries a commit no round read, merges only after the user has seen those rows and commits, even under a merge order or a full autonomy given before.

## Batch

Several issues handed over at once (« ship them all ») run push right: the user is asked once, late, with everything prepared.

- One issue at a time, each to a reviewed PR, no checkpoint in between. Each plan is written and checked like any other; its approval moves from before ship to the PR review, where the user sees plan and code together.
- A question of the user's (product, design, a contradiction between plan and review, a choice between two shapes) is never settled: it goes under the plan's `## Questions` with its recommended answer, the plan is attached to the issue the way `/ship-issue` step 2 does, that issue stops, the queue goes on.
- At the end, one brief: first every issue that needs the user, each one once: stopped on a question, with its plan; at the review cap, blocked or in error, with what stopped it; its PR link when it has one. Then per shipped PR, what was produced, why, its link.
- A single issue, or anything irreversible, keeps § Human gates as written. In a batch the merge stays with the user even where the repo's merge rules allow an agent: it is their only approval of the plan.

## Following a run

A **run** is a Claude session of its own, one issue per run, started with `~/Documents/mylife_in_a_vault/systems/start-run.sh [--model sonnet] [--todo <id>] <project> <run-name> "<prompt>"` (`--model sonnet` only for a `/ship-issue` run whose plan has `Model: sonnet`; `--todo <id>`: the app to-do the run works on, when it has one: a stopped run's need then lands on it, else on the project) (`<project>`: the last folder of the path in `.claude/project-lead`; `<run-name>`: the issue id in lower case, `cre-441`, or a short slug of the ask: a-z, 0-9 and `-` only). It runs on the engine, the fixed PC `radiator`, when it is ready for that project, else on this machine; it queues on that machine's memory by itself, at effort high, with no lead role, and ends by writing its report to a file. The script prints its address (`radiator/t9`). Then `start-run.sh --wait <address>` in a background Bash call: its first line says how the wait ended, and the rest is what to read. `report`: the run's report follows (an `output.md` template, or a question). `blocked`: a dialog or a question holds its screen: one you can answer as the user already settled it, with `hc keys <address> …`; else to the user. `exited`: the session ended with no report: its screen's end follows, to the user. `cap`: 2 h passed: `hc interrupt <address>`, then to the user. The proof path in a report is in the worktree on the run's machine: `hc file read --on radiator <path>` reads a file there. A start that fails: its error line goes to the user. On its report: read it; a report at the review cap goes to the user with its open rows and its suspect, and the project lead orders no more rounds and no more fixes by itself, and does not merge the PR; otherwise, once the PR's CI is green, check it against the repo's merge rules and apply what they ask (a vouch, a label), then merge it when they allow an agent to: a `mergeable` of `UNKNOWN` (right after a force-push) is GitHub still computing, so read `gh pr view <n> --json mergeable` again until it says `MERGEABLE` or `CONFLICTING`, and only `CONFLICTING` is a conflict; a squash merge takes the messages of the PR's commits, merge commits left out, as its body (`gh pr merge <n> --squash --body-file <file>`, the file from `gh pr view <n> --json commits`), since a why lives only in a commit message; otherwise leave the merge to the user, naming why; with a tracker, once the PR is merged, by the session or by the user, move the issue it closes to the team's first status of type completed, unless its status already has that type (« list a team's statuses », « change the status »): a merged PR does not always move its issue; log it in the app (`log_done`), tell the user in one message with the open points and the PR link. A report that names `.notes` files in a worktree: move them (on radiator, with `hc exec --on radiator mv …`) to the main checkout's `.notes/<branch>/` before the worktree is removed. A run that asks a question the user already settled in this session gets the answer with `start-run.sh --send <address> "<answer>"`, then the same wait; the report says what was sent; a design or scope question goes to the user. A run ends with `hc kill <address>; hc rm <address>`: once its PR is merged or closed, or on a report with no PR (skipped, blocked, an error) once it is passed on; its name is free again for a new run of the same issue.

## Rules

- Judgment in session, implementation in runs and subagents: the project lead reads app code to shape, challenge and review; it does not edit it. The one exception is the verify map, which is the project lead's own file.
- Every answer sent to a run or a subagent traces to something the user said or a file they validated.
- Nothing secret in a run's or a subagent's prompt: it lands in the transcript.
- The brief to a run or a subagent is the command plus the decisions of this session, one paragraph; the user does not repeat themselves. The commits' shape and the PR body's sections come from the `commit` skill, never from the brief. A PR stacked on another: the brief says `gh stack` (`commit` skill, `pull-request.md`), never a base branch by hand. An environment workaround a brief carries twice (a variable, a driver, a script that fails) goes once into the repo's `CLAUDE.local.md` or its verify map, and leaves the brief.
- A draft with no branch (an issue draft, a triage) moves from the scratchpad to `~/Documents/mylife_in_a_vault/projects/<name>/drafts/` once it is shown to the user and waits on his go (`<name>`: the last folder of the path in `.claude/project-lead`), and the to-do or STATUS points to it: a scratchpad dies with its session (formulaire-qf, 2026-11-02: five drafts and plans lost). Plans: § Following a run.
- Every deliverable has one owner from the ask to the merge, and that owner checks it against the ask, not only against itself.
- Before stating the state of a branch or of prod, `git fetch` and read `origin/<branch>`; for prod, the sha of the last successful production deploy run (`gh run list --workflow <deploy> --status success --limit 1 --json headSha`; no Actions deploy: ask the user where prod's sha shows). A local branch can be days behind.
- Ask the user only product or preference calls. When the app, the console, the browser or a logged-in CLI can answer, run it and show the result.
