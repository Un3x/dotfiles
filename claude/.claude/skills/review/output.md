# Output format

## Contents
- The report: one report for every reader
- Severity, Type, Check
- Constat
- Verdict
- Size, Risk, Proposed
- Language
- Template
- Links
- Posted on the PR

## The report

One report, whatever its sources: Codex, layered-rails, the specialists and the local passes merge into one list, with no section per source. Every finding is proven (`SKILL.md` § Rules) and numbered from 1, most severe first; a new round numbers again from 1. The report is read in three places, from the same file: the local report (the Inbox item, the brief's `## Result`, the round file of `/ship-issue`), the full review page, and the comment on the PR, which is the report's **TL;DR**: everything above § Details. Its reader decides at a glance whether to dig in, then an agent gets « handle items 3 and 5 »: the numbers are the same everywhere.

A **capture** goes with a finding when it shows its constat faster than words, cropped to what it shows: **seen on screen** (a UI bug, a broken layout, a wrong text or state, a screen the PR changes where it should stay the same, from the review's own drive of the app) or **visual direction** (the screen or pattern the app already shows). An ask delivered on a screen gets one capture of that screen. Captures stay in the local report, on the item's `Capture:` line; on the PR, the captures of a posted review go in one comment right after it, attached with the `gh-image` skill, one line above each: the finding's number, then what the screen shows (the page, the action done, the browser). With no capture, no comment.

## Severity

- **critical**: breaks prod, data or security.
- **important**: a user will hit it, or the next feature of the same kind will pay for it. A hollow test (one that survives the mutation of what it covers) is important. An `ask` finding for a missing or deviating line, or an extra that crosses a stated limit, is at least important.
- **minor**: debt, simplicity, a missing test, a detail.

A missing announcement (changelog, release note, doc) ranks by what it announces: a change in behaviour is important, information only is minor.

## Type

One of: `ask` (a line of the ask missing, deviating or unclear, or an extra that crosses a limit), `bug`, `test`, `design`, `simplicity`, `readability`, `rule` (a written rule the diff breaks), `security` (a finding of `review-checklist.md`'s trust boundaries or authorization), `personal data` (its personal data category), `pre-existing` (a bug in code the diff did not change, left out of the verdict and the checks).

## Check

The TL;DR opens on five checks (the short form excepted), each one row: its mark first, its name, the numbers of its findings.

| Check | Its findings |
|---|---|
| Alignment: the solution answers the problem described | `ask` |
| Logic: no bug, tests that protect | `bug`, `test` |
| Code review: design, rules, simplicity, readability | `design`, `rule`, `simplicity`, `readability` |
| Security | `security` |
| RGPD: personal data | `personal data` |

Mark: ✅ no finding · ⚠️ only `minor` ones · ❌ at least one `critical` or `important` · — not checked (Alignment when no ask was found).

## Constat

The **wait-what** pitch of the finding, written for the PR's author (who may be the PO, not a developer): the risk, not its proof: what can happen, when, and what the user gets, in one sentence of about 20 words, a little context, in ASD-STE100 Simplified Technical English, in the words of the repo's `GLOSSARY.md` when it has one (`GLOSSARY-MAP.md` leads to the right one). It names the behaviour a user or a developer meets: names from the product (an app, a screen, an endpoint), no code names, no quotes, no proof: they go in § Details. Reread each constat as the author: a sentence that needs the code to be understood is rewritten. A finding that only exists in the code names the screen, the data or the change it touches.

## Verdict

From the findings, `pre-existing` left out; the first that matches: `needs rethink` (the ask is `off-target` and closing it needs a new approach, or a `critical` or `important` `design` finding questions the approach itself), `fix first` (a `blocking` row, § Size, Risk, Proposed), `clean up first` (a `minor` one), `ship it`.

## Size, Risk, Proposed

The Inbox turns each finding into a point Thomas answers on its own, and shapes the request from these three words.

- **Size**, from the diff without its tests: `small` (one area, under about 50 changed lines), `medium` (up to about 300 lines, or two or three areas), `large` (more).
- **Risk**, from what the changed code touches, the highest that applies: `high` (data written or migrated, authentication or authorization, personal data, payments, production config), `medium` (a behaviour a user meets), `low` (text, tests, an internal change its tests cover).
- **Proposed**, one per finding: `blocking` for a `critical` one, and for an `important` one by default; `reserve` only for an `important` one that can ship and be fixed in a later PR, its constat saying why; `ok` for a `minor` or `pre-existing` one. The verdict follows it (§ Verdict). Thomas changes it in his answer. The TL;DR is still written in full, every row included: when he answers point by point, the app sends the lead the points he kept, and the lead posts only those (§ Posted on the PR).

A `small` PR with `low` risk and no finding gets the short form: the title line, the header line, the Checked and Not checked lists, then the `Sources:` line; no Check table, no § Details.

## Language

The whole report is in the project language, labels included, since one file is read everywhere. The English words below are the canonical ones: `file_review_request` takes the verdict in them, and an agent reading a round file maps the report's words back to them. FR: verdicts `needs rethink` → « À repenser », `fix first` → « À corriger d'abord », `clean up first` → « À nettoyer d'abord », `ship it` → « Prête » · severities « Critique », « Important », « Mineur » · types « demande », « bug », « test », « conception », « simplicité », « lisibilité », « règle », « sécurité », « données personnelles », « préexistant » · checks « Alignement », « Logique », « Revue de code », « Sécurité », « RGPD » · labels `Review` → « Revue », `Commit` → « Commit », `Ticket` → « Ticket », `delivered` → « livré », `partial` → « en partie », `off-target` → « à côté », `Round` → « Tour », `Checked` → « Vérifié », `Not checked` → « Pas vérifié », `Reproduce` → « Reproduire », `Result` → « Résultat », `Expected` → « Attendu », `Class` → « Classe », `Where` → « Où », `Direction` → « Piste », `Why` → « Pourquoi », `Notes (off the verdict)` → « Notes (hors verdict) », `Posted on the PR` → « Publiée sur la PR », `Capture` → « Capture », `Details` → « Détails », `Fixed and rejected` → « Corrigé et écarté », `Fixed since round N` → « Corrigé depuis le tour N », `Rejected` → « Écarté », `Full review` → « Revue complète », `Check` → « Contrôle », `Findings` → « Points », `Constat` → « Constat », `Sources` → « Sources », `Size` → « Taille » (`small` « petite », `medium` « moyenne », `large` « grande »), `Risk` → « Risque » (`low` « faible », `medium` « moyen », `high` « élevé »), `Proposed` → « Proposé » (`ok` « OK », `reserve` « Réserve », `blocking` « Bloquant »). `Author:` stays in English: the Inbox reads it.

What goes around the report (a brief's `## Result`, its notes off the verdict, the line that says where the review was posted) takes the same language, and names each link: `Posted on the PR: [review](<review URL>) · [full review](<page URL>)`.

## Template

A section with nothing in it is left out. The data flow diagram of step 8 is a working tool, not part of the report.

```
## Review: [PR title or branch] — [Verdict]
Author: [PR author login] · Commit: [[short SHA]]([PR]/commits/[SHA]) · Ticket: [[ID]]([its URL]), [the part of it this PR delivers] — [delivered | partial | off-target] · Round [n] · Size: [small | medium | large] · Risk: [low | medium | high]

| | Check | Findings |
|---|---|---|
| [mark] | [check] | [n, n] |

| # | | Constat | Proposed |
|---|---|---|---|
| [n] | **[Severity]** · [type] | [constat] | [ok | reserve | blocking] |

## Details

**Checked**
- [one thing the review ran or read, then its result: specs and CI, each screen driven, audits, each second opinion and its status]

**Not checked**
- [one thing it could not check: why; a second opinion `not run — <reason>`]

### [n]. [the constat, cut to a title]
**[Severity]** · [type] · [for `ask` and `rule`: the line or rule, quoted, and where it comes from]

[the body of its type, below]

**Where**
- [what this place does in the story]: [link]

**Direction**: [a way to go, in a few plain words, never code; two ways joined by « or »]

**Capture**: [path]

## Fixed and rejected
**Fixed since round [n-1]**: [each earlier finding now fixed, in a few words].
**Rejected**: [each finding a second opinion or a specialist raised and the review rejected, then why, in one line].

Sources: [Codex, layered-rails, each specialist: <raised>/<kept>]
```

The short form (§ Size, Risk, Proposed):

```
## Review: [PR title or branch] — ship it
Author: [PR author login] · Commit: [[short SHA]]([PR]/commits/[SHA]) · Ticket: [[ID]]([its URL]), [the part of it this PR delivers] — [delivered | partial | off-target] · Round [n] · Size: small · Risk: low

**Checked**
- [a few words]

**Not checked**
- [a few words]

Sources: [Codex, layered-rails, each specialist: <raised>/<kept>]
```

The `Sources:` line is for the harness, which counts who found what; it is the report's last line.

`minor` rows and titles take no bold. With no ask found, the `Ticket:` part says « no source found ». The body, by type:

- `bug`, `test`, `pre-existing`, `security`, `personal data`: one block per axis, its label in bold on its own line, one short sentence per line, so no block reads as a wall:

  ```
  **Reproduce**
  1. [one step]

  **Result**: [what happens]

  **Expected**: [what should]

  **Why**
  > [the claim of the PR or the commit it breaks, quoted, when there is one]
  - [one cause per line]

  **Class**: [the kind of bug, when the diff holds several instances]
  ```
- `ask`: `**Result**: [what the user gets]`, or for an `unclear` line, what would settle it and who decides.
- `design`: who decides or holds what today, who should, what disappears if it moves, in plain words.
- `simplicity`, `readability`: what it costs.
- `rule`: how the diff breaks it.

## Links

Every place a finding names is a link pinned to the head commit, never to a branch: a file's lines (`blob/<SHA>/<path>#L<a>-L<b>`), a commit (`commit/<SHA>`; in the header, `<PR>/commits/<SHA>`, which `publish.sh` reads), the PR's text, an outside page (a doc, a mockup). Build each blob link with `pin-link.sh <owner/repo> <SHA> <path> <pattern> [end pattern]`, run in a checkout that has the head commit: it fails when the pattern is not at that commit, so a line number is never counted by hand. The link text is the file name and its lines (`grouping.rb#L84-L88`). On a private repo the links stay: its readers can open them.

## Posted on the PR

One GitHub review, event `COMMENT`, never an approval or a change request: `gh api repos/<owner>/<repo>/pulls/<n>/reviews --input review.json`, the file holding `commit_id` (the head SHA), `event: "COMMENT"` and `body`, with no line comments. An approval is its own act: posted only when Thomas's answer for that PR says « approve », typed in this session or sent from his Inbox, never a brief or a relay; on the head he saw, after the wait in `../work/SKILL.md` § Human gates; alone (`gh pr review --approve`).

- **When**: under an auto-review brief on a public repo (`gh api repos/<owner>/<repo> -q .visibility` says `public`), the review is posted with no go, the body's first line `Automatic review, not yet read by Thomas.` (FR: « Revue automatique, pas encore lue par Thomas. »), and nothing is posted when no row is proposed `blocking`: a post gives its readers something to act on. That post holds only the `blocking` rows (§ Body), since Thomas's pass removes the others (simplifions#318, 2026-12-11: 2 points kept of 7). Every other review (a private repo, or one asked for in a session) is posted only once Thomas has read it and says go, by day and by night; a brief is never the go.
- **Body**: the report's TL;DR as written, cut mechanically so its words never drift from the report: `awk '/^## /{n++} n<2 && !/^Sources:/' <report>` (every line above § Details; the short form's `Sources:` line left out), every row included; an automatic post takes the point-by-point shape below with the rows proposed `blocking`, the report's own verdict, and no closing line; then, on a public repo, `Full review: [URL]` as its last line; on a private repo, the rest of the report (§ Details and § Fixed and rejected, the `Sources:` line left out) in one `<details><summary>[Details, in the project language]</summary>` block, with a blank line after `</summary>` so its markdown renders. No path outside the repo; `Capture:` lines left out.
- **Point by point**: when Thomas answered point by point, the app sends the lead « Poster la revue : points 1 (réserve), 3 (bloquant) · verdict : … · dernière ligne : … ». The body is then the title line with that verdict, in the report's language (§ Language), in place of the report's, the header line, and only the rows it names, numbered as in the report, with no Check table; then the closing line it gives (« Revue relue par Thomas : N points gardés sur M »); then `Full review: [URL]` or the details block, as for the body above. When an automatic review is on the PR, this body replaces that review's body, its automatic first line dropped, rather than a new review: its id is the last of `gh api repos/<owner>/<repo>/pulls/<n>/reviews --paginate --jq '.[] | select(.body | startswith("<that first line>")) | .id'`, then `gh api -X PUT repos/<owner>/<repo>/pulls/<n>/reviews/<id> -F body=@<file>`. The app derives that verdict from his kept points: any `blocking` → `fix first`, else any kept `minor` → `clean up first`, else `ship it`.
- **Full review page**: on a public repo, run `publish.sh <local report> <PR URL> <repo checkout>` before the post: it publishes the whole report on review.comes.sh and prints its URL. Empty output with exit 0 means a private repo. A non-zero exit names what blocked it. A local path or a capture left: take it out of a copy of the report and run again on the copy. Any other block (a failed `gh` call): post the review with § Details folded in, as on a private repo, and say why in the report back.
