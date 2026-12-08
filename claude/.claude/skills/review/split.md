# Split review

The default `/review`: one agent carrying every pass gives the last ones less attention, so each domain gets its own agent with only its part of the checklist. The report, the bar for a finding and the rounds stay those of [`SKILL.md`](SKILL.md).

## Steps

1. **Gather the diff** as in `SKILL.md` step 1. A PR is checked out here (`gh pr checkout`), before anything starts. Fix the range every specialist reviews: `main...HEAD`, the latest round's `Commit:` onwards, or the files given. Done when the tree and the range are set.
2. **Launch in parallel, in the background** (when this review runs in a subagent: one after the other, in the foreground, since a subagent that waits on a background run ends its turn):
   - Codex, as in `SKILL.md` step 4, without its checkout.
   - One subagent per specialist below, on the model this session runs on. Prompt exactly `Read ~/.claude/skills/review/split.md § Specialists, then review <target> on <range> as the <name> specialist. Never edit code.` plus the earlier rounds when there are some.

   Done when all are launched.
3. **Merge**, the coordinator's job, as `SKILL.md` step 7 does for Codex. Wait for every report; a specialist that fails or times out is `not run — <reason>`. Each finding is verified against the code at the bar of its pass. That means a failure scenario for a `bug`, `test` or `ask` row, the who-holds-what for `design`, a cost for `simplicity`, and a reading cost for `readability`. Several instances of one kind of bug become one row with its `Class:`. A bug in unchanged code is a `pre-existing` row. A rejected finding keeps its one-line rebuttal under § Fixed and rejected. Done when every finding is kept, merged or rebutted.
4. **Report** as `SKILL.md` steps 8 and 9. The layered-rails findings are `design` rows of the Design specialist; its count goes on the `Sources:` line with each specialist's (`<name> <raised>/<kept>`); a specialist `not run — <reason>` goes in the `Not checked` part of § Details. Done when the report is written.

## Specialists

Each one reads `SKILL.md` § Rules for the bar of a finding, and the repo's `REVIEW.md` files: the root one, plus any in a folder the diff touches. Each writes its findings, ranked by severity, in the shape of [`output.md`](output.md), with their details. With earlier rounds, each checks that the findings of its own domain are fixed and does not raise a triaged one again. Each reviews only its domain and leaves the rest to the specialist who owns it: a narrow brief keeps its attention on one domain.

- **Asked**: [`asked.md`](asked.md), the whole pass, verdict included.
- **Critical**: [`../review-checklist.md`](../review-checklist.md) Pass 1, then the edge cases and performance of Pass 2.
- **Design**: `../review-checklist.md` Pass 3, with [`../design-grid.md`](../design-grid.md). On a Rails app it then applies `~/.claude/skills/layered-rails/SKILL.md` § Quick Start, § Core Principles and § Extraction Signals, and its `workflows/review.md` without § Process step 4, § Anemic Job Detection, § Resolving Violations, § Output Format, § Severity Levels and § Example Review; its § Review Checklist alone judges a non-AR class under app/models/, and its links to analyze-services.md stay unopened. In this mode it replaces the separate layered-rails reviewer.
- **Simplicity**: `../review-checklist.md` Pass 4, then the rest of Pass 2: conditional complexity, test gaps, dead code, naming, readability.
- **Rules**: `SKILL.md` step 5, the written rules and the lessons ledger, its findings `rule` rows.
