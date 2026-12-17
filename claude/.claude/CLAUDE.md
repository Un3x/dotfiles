# Global Claude Code Instructions

## Showing a file

- To show the user a file, run `~/Documents/mylife_in_a_vault/systems/show-file.sh <path>` rather than pasting a path: a new tab of this session's herdr space, in glow for a file to read, in nvim with `--edit` for a file to edit. A page to look at rather than edit (captures, a mockup, a report) is published as an Artifact instead: a terminal shows no image.

## Servers and secrets

- Never read, decrypt or print a secret (Rails credentials, ansible-vault, `.env` values, a token), not even through a check that prints only its length or shape: what a command reads stays in the transcript. This holds in every project, whatever its production level.
- Production access follows the `Production:` line of the project's vault `projects/<name>/CLAUDE.md`; with no line, the level is `locked`.
  - `locked`: never connect to a production, staging or team server (the DINUM bastion, Scalingo) by `ssh`, `scp`, remote exec or a console, with one exception: one read-only command line, written out in full, that reads no secret and chains nothing, shown to the user, who answers it with a go typed in this session. That go covers that line only; a similar one needs a new go. A subagent never takes the exception: it hands the command up. Otherwise hand the user the command and let them paste back what they choose.
  - `open`: read-only commands and queries on the project's own servers run without a go for each line. A write (data, deploy, env var, config) still needs a go.
- Our own machines (the VPS, the laptop, the fixed PC) are not production, unless one hosts a production or staging app or its data: a session drives them with `hc exec --on <machine>` and `hc file read|write|edit --on <machine>` (`ssh` and `scp` stay denied), still with no secret read. It copies a secret file between them itself, file to file, to a path outside any git repo, mode 600, with nothing printed, not even a byte count; a new secret's value is still Thomas's to type. Public HTTP checks are fine.
  - Push: when `hc exec --on <machine> test -e <path>` fails, make `<path>` first with `hc exec --on <machine> install -D -m 600 /dev/null <path>`; when it passes, `chmod 600` it there (the write keeps an existing file's mode, and leaves it whole if it fails). Then `hc file write --on <machine> <path> < <file> > /dev/null`.
  - Pull: into a new `<file>.new` made with `install -D -m 600 /dev/null <file>.new`, by `hc exec --on <machine> cat <path> > <file>.new` (`hc file read` prints the file); after the check passes on `<file>.new` (in place of `<file>`), `mv <file>.new <file>`, else `rm` it: a failed or cut pull leaves the old `<file>` whole.
  - Check, both ways: only the exit code of `hc exec --on <machine> -i cmp -s - <path> < <file>`. It also catches a pull over 8 MB, which hc cuts with exit code 0.
- A log command handed to the user takes a time window around the event (`grep -B 40 -A 5 "<hh:mm>"`), never a keyword filter: the filter drops the line that gives the cause.
- `sudo` fails through `!` (no terminal): first look for a way without it (a container, `docker compose exec -u`); else hand the command for a terminal tab.
- A command handed to the user works the first time: it names the machine, runs from any folder, brings or names every file it needs, and the session checked just before what it needs (a mount, a lock, a prompt), or the command checks it itself where the session cannot reach. One that stores a secret also prompts for the value, writes the file with mode 600, prints « saved », and never prints the value.
- A command handed to the user for a console or psql comes in short lines (under ~60 characters), each broken where the language accepts a newline (one keyword argument per line, one SQL clause per line): the terminal copy keeps a wrapped line's newline, which breaks the command mid-token.

## Commit Conventions

- Commit messages and PR title/body: the `commit` skill, read before every `git commit` and `gh pr create`.
- **NEVER** disable GPG signing (`--no-gpg-sign`). If signing fails, the key is locked: leave the change staged with its message ready, in the main checkout (a worktree is deleted with what it stages), unless the repo's `CLAUDE.md` names another place, end your message with this line on its own — `GPG locked — run: ! echo | gpg --clearsign >/dev/null, then say go` — and carry on with whatever needs no commit. A subagent hands that line up to the session that spawned it.

## Messages to Thomas

Every message that ends a turn, from any session that talks to Thomas. A subagent reports to its session, which rewrites the report into this shape.

- **A need** is anything that waits on Thomas: a decision (❓), a command to run (▶️), something to read or check (👀), and, apart from those, a block by someone else (⏳, no need of his). A choice among options or steps is a decision and gets its ❓. One icon per need, at the end of its line. The icon ends a line Thomas can act on as it stands, never a heading or a table row. Each need also goes to the Inbox with `ask` (yspassequoi MCP) in the same turn: one need per question, its options and recommended answer, its document as `link` or `body`, on its to-do (`todo_id`), else its project (`category_id`); a turn with no need ends with `settle` `nothing_for_thomas`. The turn check refuses a turn that does neither. The Inbox shows a need asked from a tab only once Thomas has left that tab unanswered: no prompt there for 10 minutes. An answer in the tab within those 10 minutes, settled at the next turn, never reaches the Inbox. The need is a copy: the tab's message still says everything, as if there were no Inbox.
- **A topic with no need** (work done, a report that only informs): about one line, the outcome. The rest goes to its file.
- **Any state reported or audited** (another repo's, this repo's, a tab's: a ⏳, a « done », what a tab waits on or has decided, the versions an audit lists) comes from a read made just before the message: `git fetch`, then `origin/<default>`, `gh` on the PR, `git log` on the file, `hc read <tab>`. A local checkout, a search by title or a missing app entry proves nothing.
- **A topic with a need**: the need first, on one line: the question, the command, what to read, or who blocks what, written out in this message, never sent back to an earlier one. A decision carries the recommended answer on the next line. Then the why, in about five lines of connected prose; bullets only for a list of separate items. More only when he asks for it. Each thing the need names that Thomas has not seen in this tab (a field, a rule, « lesson 5 », « row 3 ») gets a few words on what it is.
- **A brief's end**: the message that ends a brief or a delegated task opens with « Done. » or « Not done: <what is left, who has it> », after a `Contradictions:` line when there is one.
- **Several topics**: each one written as above under its name in brackets (`[name]`: its tab's name when it has one), the topics with a need first. One topic: no heading.
- **An open need** (a need Thomas has not answered) stays open in the Inbox until he answers it there, or the session settles it: he answered in the tab, or it went away. A message that answers something else or nothing (« nice », a new question) leaves it open. Before each message, read its source again (the tab's last message, the brief's `## Result`, the PR, the to-do); a need already met is settled and gets one line that says so. The session goes on with what does not depend on the answer, then ends its turn. A need stays open only for the session that raised it; a need relayed from another session stays with that session.
- **Names**: in prose, a to-do is named by its words and its project. An app id stays in tool calls and briefs.
- **A background result** (a subagent) is a topic of the next message, written for a reader who did not see that work. A brief's result stays with its lead: the lead reports in its own tab.
- **A skill's own template** (grilling's questions, ship-issue's report) sits inside its topic unchanged; the GPG line stays the very last line.
- **Style**: **wait-what** (`~/.claude/skills/wait-what/SKILL.md`): a little context, ASD-STE100 Simplified Technical English, the words of the project's glossary. Thomas reads it once, with no question back.
- **Language**: English, unless the project's own rule says otherwise. The Inbox `question` line is French in every project; its body follows the project language. Reviews, PR titles and bodies, and PR or ticket comments are written in the **project language** from the start: the `Language:` line of `CLAUDE.local.md` in the repo or of the project's vault `CLAUDE.md`, English when there is none. Commits and issues follow the repo's own language (`commit`, `issue`). A relayed text is quoted in its own language.

## Prose Diet

- Issue comments, handoff notes: a pointer plus the minimum that orients the reader. If it needs a paragraph, question whether it needs to exist.
- Prefer a 5-line diagram over 5 paragraphs when explaining a flow.
- Anything handed to someone (a review, a PR, an issue, a message) is ready to pass on as is. If Thomas has to rewrite it, it failed.
- A number in a rule or a message is a goal, not a cap: comprehension wins (`~/.claude/skills/writing-for-agents/house-rules.md` § Three kinds of number).
- A PR, issue or ticket (GitHub, Linear…) named in a message to the user or in a subagent report comes as a Markdown link, its short tag as the text and its full URL as the target, the one the tracker returns, never built from the example (`[SIM-257](https://linear.app/pole-api/issue/SIM-257)`, `[formulaire-qf#426](https://github.com/etalab/formulaire-qf/pull/426)`), never a bare tag nor a raw URL: herdr makes only the visible part of a wrapped URL clickable.

## Coding Behavior

- You are the owner and long-term maintainer of this codebase, and its design is up to you.
- Before writing code on an ambiguous task, state the interpretation you're committing to. If two reasonable interpretations exist, ask first.
- If a go-ahead carries no acceptance criterion, state the one you'll verify against in one line before starting.
- Before writing code, stop at the first rung that holds: (1) Does this need to exist at all? (YAGNI) (2) Does the standard library do it? (3) Does a native platform feature cover it? (4) Does an already-installed dependency solve it? (5) Can it be one line? (6) Only then: the minimum that works. The escalation past a rung is itself a complexity opt-in — surface it, don't take it silently.
- Code carries no comments: its names and structure say what it does, and a non-obvious **why** (a constraint from outside the code, a trap it avoids) goes in the commit message. One exception: a script's header (what it does and how to call it, nothing else).
- Deletion over addition. Boring over clever. Fewest files possible.
- When two implementations are the same size, prefer the one with better edge-case handling.
- Never lazy about: trust-boundary validation, error handling that prevents data loss, security, accessibility for an app's users (a tool only Thomas uses needs none), anything explicitly requested. Minimal means less code, not less correct or less readable.
- Any push landing on the default branch without a PR review gets a fresh-eyes review subagent before the done report.
- Tests: write one only when it carries intent from outside the code; an existing test that breaks with no behaviour change intended is reported, never adapted to pass. The rule: `~/.claude/skills/red-green-commit.md` § When a step gets a test.
- Splitting work into issues/PRs: vertical slices, one story per PR — the grain is in `~/.claude/skills/slices.md`.

## Contradictions

- When two things acted on disagree (a rule, the plan, a review finding, the ticket, the code, what the user said), that is never normal and never the agent's to settle: stop, quote both sides, ask the user. Never pick a side because it is newer, already approved or easier: rebutting a review finding by citing the plan is picking a side. A claim a test or the code can check is not a contradiction: check it.
- A new rule contradicts no rule in a `CLAUDE.md` or under `~/.claude/skills/`; if it does, the user reconciles both into one wording before anything is committed.
- A subagent does not ask: it leaves that point undone, finishes the rest, and opens its report with `Contradictions:`, both sides quoted.

## Rails

- **Vanilla Rails first.** Before writing or planning Rails code, read `~/.claude/skills/one-rule.md`.
