# How we write for agents

Our house rules on top of [`SKILL.md`](SKILL.md) (mattpocock's, kept verbatim but for its line pointing here; upstream checked by the vault's `systems/upstream.sh`) and Anthropic's [skill best practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices). The files they shape are read by agents that have none of the context in which they were written.

## Shape of a skill

- **`SKILL.md`**: the role in three lines, the steps in order, around five rules; the rest is disclosed as `writing-for-agents` says. **Siblings one level deep**: a sibling never links another sibling; the model reads a second-level link as `head -100`. A sibling above 100 lines opens with `## Contents`.
- **Shared behaviour is factored, at the level it is shared.** A gesture two skills perform is a skill both call, through the Skill tool (a `/name` in prose gets no call). Reference two skills read is a plain file at the root of `~/.claude/skills/` (as `tracker.md`) when skills only read it, and a reference skill (as `codebase-design`) when the agent must also reach it on its own; never one skill's sibling. A root file holds the content it needs, or points to another root file, never into a skill. Our process is shared in our configuration; what the skills of one code repository share stays in that repository's `.claude/`.
- **A rule states its why in general words.** No date, no PR, no ticket, no project name. A story that only explains one case is dropped, moved to that project's own rules, or turned into a general rule that covers it. A rule whose defect no longer occurs is removed.
- **A rule is strict, and tested.** No hedge word (« reasonably », « where appropriate », « if needed »): a number, a named case or the target behaviour. A line in doubt gets the **no-op** test. A term replaces a sentence only when its definition covers exactly the same cases, no fewer and no more; on this point it overrides SKILL.md § Leading words.
- **Three kinds of number.** A **goal**, most of them, is written as one ("about 72 characters"): it holds for about 95% of usual cases, and comprehension wins when they clash: say what is necessary and sufficient, then stop. Reality checks the goal: when a count shows it missed often, challenge the goal or the way we write. A **restriction** is written as a cap: a hard limit a project or a best-practice skill sets on purpose (a design system's sizes, timings, contrast), or a stop that signals a deeper problem (ship-issue's three review rounds). A **measured** number (a count, a size, a rate observed) lives in the audit that measured it, dated; a rule that needs it points there, because a copied measurement goes stale.
- **Move sections, don't rewrite sentences.** A file refined by twenty sessions is cut by moving its paragraphs, each one given a fate.

## Thresholds, and what they protect

The "about" rows are goals; the two corrections are a restriction, and a duplicated paragraph met while reading is removed. A file past a goal is read: it is a finding only when the extra is not needed.

| Threshold | Value | Protects |
| --- | --- | --- |
| lines of a `SKILL.md` or a `CLAUDE.md` | about 100 | that a rule at § 5.3 weighs as much as at § 1 |
| characters of a model-invoked description | about 400 | every turn of every session, where all are loaded |
| rules / boundaries | about 5 | that they stay read |
| toc on a sibling | from 100 lines | that a partial read sees everything it holds |
| duplicated paragraphs | 0 | a single source of truth |
| user corrections on the same rule | 2 repeats after the rule → a check when one can catch the miss, else move or rewrite; a rule an automated check (a spec, a lint) can enforce becomes that check from its first occurrence, and the prose only points to it; any other new rule waits for its second occurrence, or one that cost a PR or a redo | that prose broken twice becomes a control when a check can catch the miss, else moves or gets rewritten, and that a rule a check can hold costs no second miss ([Fowler](https://martinfowler.com/articles/exploring-gen-ai/harness-engineering.html)) |

## `CLAUDE.md`

Read in full at every turn. Anthropic: under 200 lines, and for each line ask "would removing it make Claude err?" — if not, cut. Adding a line means removing one, or pointing to a skill loaded only on invocation.
