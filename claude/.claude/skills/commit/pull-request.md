# Pull request title and body

The reader is the reviewer, then the developer who lands here from a commit months later when the issue is archived ([`readers.md`](readers.md)): the why must stand without the tracker.

- **One PR = one functionality**: the grain is in [`../slices.md`](../slices.md).
- **Stacked PRs** (a series where each builds on the one before) go through `gh stack` (`init`, `add`, `submit`, `rebase`), never PRs based on each other by hand. A stack merges from the bottom (merge-async); then the next PR is rebased onto main and its specs run again.
- **Title**: the story of the branch, shaped like a commit subject and held to its length (`SKILL.md` step 1). A one-commit PR takes its commit subject verbatim.
- **Body**, this shape and nothing else (no headers, no test plan: CI and the diff are the test, the risky cases below excepted, no restating of the issue):

  ```
  <one to three lines: what the reader gets, and the one constraint or trade-off they must know>

  Closes <ISSUE-ID> → <issue URL>
  ```
  Under `Closes`, when the change is user-facing, one line says what the verify drive showed: the action, the result seen, the browsers it ran in and, when short, the read-back quoted, so the reviewer starts from a proof instead of redoing it. Never a local path (`tmp/verify/…`): the reviewer cannot open it, and it is gone once the worktree is removed. Each change the plan did not name (a consolidation, a test, a doc, a change of behaviour) gets its own line after it, so the reviewer sees what the diff alone hides. A PR with risky cases ([`../red-green-commit.md`](../red-green-commit.md) § When a step gets a test) adds two lines for the user to validate: the cases covered, and the cases left untested, each with its why. The last line becomes `Suite de` (`Follow-up to` in a repo whose PRs are English), `Related` or a sha for a follow-up without an issue. Visible proof, the kind the `verify` skill names for a PR, attached with the `gh-image` skill (Skill tool). Numbered steps to test by hand only when the diff does not make them obvious. The commits are the reading path: when their order matters, one line says « à lire commit par commit » (« Read commit by commit » in a repo whose PRs are English) with the first one to open, named again after each rewrite of the branch (its old sha points at the version before the fixes); when the user has published a review guide for it (`/review-guide`), its link goes on the line after.
- **Reviewers**: after `gh pr edit --add-reviewer a,b`, read `gh pr view --json reviewRequests` back: a login can drop with no error.
- Review replies and follow-ups on our PRs: Thomas posts them. A follow-up that changes the scope goes on the issue as a question; a technical leftover becomes its own one-line issue or stays in `.notes/`; Thomas talks to the team.
