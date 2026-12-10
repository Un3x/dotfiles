# Who reads what

Each artefact has one reader, and its length is what that reader has time for.

| Artefact | Reader | When | They need | Goal | Links to |
| --- | --- | --- | --- | --- | --- |
| Commit | the developer in a production incident, from `git blame` / `git log -S`; the PR reviewer second | 2 am, no ticket open | what changed, in a word they can grep; the why when the subject cannot carry it | [`SKILL.md`](SKILL.md) steps 1 and 2 | nothing: GitHub resolves the sha to its PR |
| Pull request | the top: every reader, the PO included; the detail: the reviewer, and the same developer six months later, when the issue is archived | opening the diff, then the commits in order | one functionality ([`../slices.md`](../slices.md)); the high-level why, the one constraint and the decision asked; the proof; how to test only when it is not obvious from the diff | a TL;DR of 1 to 3 lines + `Closes`, then the detail under headings; a review guide the user may publish (`/review-guide`) when the commits alone cannot carry the read | the issue, for the whole story; the guide for a large PR |
| Issue body | the PO first, then the dev, the tester and the agent that ships it ([`../issue-template.md`](../issue-template.md)) | deciding, prioritising, briefing, then building | above the line: why, what to decide, the criteria, what it will not do — in plain words a twelve-year-old follows; below it: the links, and the decisions the dev would otherwise get wrong | one screen above the line | the PR once it exists |
| Issue comment | the same readers, in a thread | a scope question needs an answer | one question, open or closed, whose answer splits, merges or bounds the issue; or the answer | a few lines | — |
| Plan | Thomas, the coding agent | before and during `/ship-issue` | the steps, the diagram, the size estimate | as long as it needs | attached to the issue as a file, never as a comment |

What does not go on the tracker: shipping logs, review rounds, rebase notes, file counts, class names above the line, and a plan written in a comment or the body (it goes as an attached file). The issue's readers asked for none of it. The technical how lives in the code, which is meant to read at a glance; the plan is a file on the issue for whoever wants the detail.
