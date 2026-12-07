---
name: commit
description: "Write a commit message, or a pull request title and body, for a reader who has none of the session. Read before every git commit and every gh pr create."
---

# commit

The commit is read by the developer in a production incident, from `git blame`, with no ticket open; the PR by its reviewer; the issue by a non-technical teammate ([`readers.md`](readers.md)). Loïc's subjects on API Entreprise are the model ([`examples.md`](examples.md)): a subject that names the change in domain words, a short body that gives the why, `Closes <link>`.

## Commit message

1. **Subject** — about 72 characters. The behaviour or capability that changed, in the repo's language, prefixed when it helps by the area in words and a colon: `Editor: paginate authorization requests`. A type prefix (`feat:`, `fix(voice):`) only where the repo's own `CLAUDE.md` asks for one. Done when the line reads as a changelog entry for the team.
2. **Body** — one to three lines in about 90% of commits: the **wait-what** pitch, the little context that makes the change make sense to a reader who never saw the session (the reason, the trap avoided, the situation before, the source of an outside limit the code obeys: a provider's minimum, a legal threshold). Empty only when the subject already carries it all. Every sentence carries something the diff cannot show. A sentence that says what the code now does (« the batch now passes the keys down ») is the diff retold: cut it. Lines wrapped at 72 characters. Never the files touched, the steps taken, the plan step, or a ticket link: GitHub resolves the sha to its PR, and the PR carries the issue. Done when nothing in it can be read from the diff.
3. **A fix to an unmerged commit of ours** (review round, decision change, red CI) goes into the commit it fixes, never appended; a brief to a subagent never forbids the force-push this needs: `git commit --fixup <sha>`, then `GIT_SEQUENCE_EDITOR=true git rebase -i --autosquash <base>` before merge (no editor opens), pushed with `--force-with-lease`. A fix that adds a change of its own (a new behaviour, not a correction) adds that change's why to the message of the commit it joins: commit it with a message whose first line is `amend! <that commit's subject>`, then the full new message, and the autosquash puts that message in place of the old one. Done when the branch reads as one story, not as the review loop.
4. Commit with the message in a heredoc, with no trailer, even when a harness reminder asks for one: attribution lines are noise in `git log`. The one exception is `Signed-off-by`, and only when the repo's `CONTRIBUTING.md` (at the root, in `.github/` or in `docs/`) asks for it: commit with `git commit -s`. In the vault and the dotfiles, which other sessions share, commit by path (`git commit -- <paths>`): a plain `git commit` also takes the changes another session staged.

## Pull request

Read [`pull-request.md`](pull-request.md) at `gh pr create`.

## Rules

- The why is written once, in the message: the plan, the issue and the PR are not files the log reader can open.
- The message speaks the repo's language, the one of its recent commits, whatever language the session runs in.
- A long subject is often a subject carrying its body: move the why to the body, never wrap the subject. When many real subjects miss the goal, challenge the goal or the way we write them.
- Code meant to go away later (a gate bypass, a shim, scaffolding waiting on another issue) gets its own commit, so the cleanup is one revert. Its SHA and files go on the cleanup issue.
- A real fix found while rewriting history stays a visible commit, announced as a change: a rewrite announced as "same diff" is not read again.
