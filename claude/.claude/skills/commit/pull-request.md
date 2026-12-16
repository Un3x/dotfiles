# Pull request title and body

Every reader reads the top, the PO included; the reviewer reads the detail, and so does the developer who lands here from a commit months later when the issue is archived ([`readers.md`](readers.md)): the why must stand without the tracker.

- **One PR = one functionality**: the grain is in [`../slices.md`](../slices.md).
- **Stacked PRs** (a series where each builds on the one before) go through `gh stack` (`init`, `add`, `submit`, `rebase`), never PRs based on each other by hand. A stack merges from the bottom (merge-async); then the next PR is rebased onto main and its specs run again.
- **Language**: title and body in the project language (the `Language:` line of the repo's `CLAUDE.local.md` or of the project's vault `CLAUDE.md`, English when there is none), labels and section names included.
- **Title**: the story of the branch, shaped like a commit subject and held to its length (`SKILL.md` step 1). A one-commit PR takes its commit subject, the same words in the project language when the repo's commits use another one.
- **Body**: when the repo's `CLAUDE.md` sets the shape of a PR body, that shape wins and the template below gives way (simplifions: 1 to 3 lines, no headings; Thomas, 2026-12-14). Otherwise, two layers. The top is read by every reader, the PO included; the detail by the reviewer and the later developer. No test plan: CI and the diff are the test, the risky cases excepted. No restating of the issue. Words the reviewer met: the issue's and the diff's, never the session's (« the plan », « the drive », « the round »).

  ```
  <TL;DR, one to three lines: what the user or the team gets, and the one constraint or trade-off they must know>

  <when the PR asks for a decision: **To decide before the merge:** the question, then the recommended answer>

  Closes <ISSUE-ID> → <issue URL>

  ## To validate
  ## Proof
  ## Changed on the way
  ## Tests
  ## Reading
  ```
  These five sections and no other; a section with nothing in it is left out. A PR whose only section would be Proof writes its proof as one line under `Closes`, with no heading; when the proof compares cases (input → result), that line is a table under `Closes`, still with no heading. Each list is a bullet list, one item per line, never items joined by « ; »; a list of cases that compare (input → result) is a table.
  - **To validate**: the decision of the TL;DR, as bullets: the recommended answer, why, its cost, the other way and its cost. Each why is a claim the code can check: check it (the gem's source, the call sites) before writing it; a false why makes the user decide on a wrong ground.
  - **Proof**, when the change is user-facing: what the verify drive showed, the action, the result seen, the browsers it ran in and, when short, the read-back quoted, so the reviewer starts from a proof instead of redoing it. Never a local path (`tmp/verify/…`): the reviewer cannot open it, and it is gone once the worktree is removed. Visible proof, the kind the `verify` skill names for a PR, attached with the `gh-image` skill (Skill tool). Numbered steps to test by hand only when the diff does not make them obvious.
  - **Changed on the way**: each change the issue does not name (a consolidation, a test, a doc, a change of behaviour), one bullet each with its why, so the reviewer sees what the diff alone hides.
  - **Tests**, for a PR with risky cases ([`../red-green-commit.md`](../red-green-commit.md) § When a step gets a test), for the user to validate: the cases covered, in a `<details>` block past about five, and the cases left untested, each with its why, always shown.
  - **Reading**: the commits are the reading path. When their order matters, « Read commit by commit » with the first one to open, named again after each rewrite of the branch (its old sha points at the version before the fixes); when the user has published a review guide for it (`/review-guide`), its link on the line after.

  The `Closes` line becomes `Follow-up to`, `Related` or a sha for a follow-up without an issue. The section names above are the English ones; FR: « À décider avant la fusion : », « À valider », « Preuve », « Changé en route », « Tests », « Lecture », « À lire commit par commit », « Suite de ».
- **Reviewers**: a teammate is asked only once our own review loop has no open row and no decision of Thomas waits on the PR: an early request has them review a PR that is about to change (formulaire-qf#497, 2026-12-10: Loïc approved twice, then was asked a third time). After their approval, ask again once, after the last change of a batch, never after each push. In a repo whose ruleset keeps an approval through a push (formulaire-qf does), a push that only rebases asks no one again: `git range-diff origin/<base> <old-sha> HEAD`, `<old-sha>` the one of the force-push lease, marks every commit `=` (formulaire-qf, 2026-12-08: three rebases after merges asked Loïc again). After `gh pr edit --add-reviewer a,b`, read `gh pr view --json reviewRequests` back: a login can drop with no error.
- Review replies and follow-ups on our PRs: Thomas posts them. A follow-up that changes the scope goes on the issue as a question; a technical leftover becomes its own one-line issue or stays in `.notes/`; Thomas talks to the team.
