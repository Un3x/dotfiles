---
name: verify
description: "Drive the real app the way a user does and prove a behaviour: launch, log in as a role, reach a feature, capture evidence. Read before starting the app, logging in, or clicking through it; `/verify create` seeds a project's map, `/verify maintain` keeps it honest."
---

# verify

An agent that has to start the app, find the admin login and click to a screen rebuilds a throwaway script every session. The map ends that: one project-local skill, `.claude/skills/verify-<app>/`, holds the launch recipe, a shared harness (launch, login per role, evidence), and per feature a file saying how a user reaches it and what proves it works, beside the drive that proves it.

## Use the map (every session that drives the app)

1. Read `.claude/skills/verify-<app>/SKILL.md` (or `<app>-verify/`, the older name) and the `features/README.md` index. No such directory → say so and offer `/verify create`; never improvise a launch or a login when a map exists.
2. Follow its Launch and Doctor sections literally, then run the feature's drive in every browser the map names. Done when the drive printed its result lines and the evidence exists at the path the skill names.
3. **Read the result lines, not the evidence.** A `PASS` is proof as it stands: the screenshots are for the human reading the PR. Open a screenshot, a log or a read-back only behind a `FAIL`, to say what went wrong.
4. A step the map describes that the app no longer does is either drift (fix the map in the same PR, or note it if the map is local) or a regression (report it, do not paper over it).

## `/verify create` — seed a project's map

1. Interview the repo, not the user: surface, launch command, seed accounts per role, harness, evidence, isolation. Rails answers in [`rails.md`](rails.md). Ask the user only what the code cannot answer: which port is free, whether the map is committed or local.
2. Write `.claude/skills/verify-<app>/SKILL.md` with frontmatter (`name: verify-<app>`, a description that names the app, the surface and « launch »), and the sections Launch, Doctor, Enter (accounts and login path per role), Drive, Evidence, Cleanup, every one grounded in what step 1 found.
3. Write the shared harness, `features/README.md`, and for the top three to five features, from routes, menus and system tests, the feature file in the shape of [`feature-file.md`](feature-file.md) and its drive.
4. Placement: local by default → real files in the vault project folder `projects/<name>/verify/`, symlink in the repo, the path added to `.git/info/exclude` (never the repo's `.gitignore`: a local map leaves no trace in the team's history). Committed, plain files, only when the user says so for that project; whether coworkers get the skill is their question to ask, not ours to settle. Work from a `git worktree` off the default branch when the checkout is dirty or on a feature branch, so nothing in progress is touched.
5. Prove it once end to end: launch, doctor, log in, drive one feature, capture evidence, clean up, then check the evidence survived. A map never run is a draft.

## `/verify maintain` — keep the map honest

[`maintain.md`](maintain.md), outcome `clean`, `changed` or `blocked`.

## Rules

- Prefer stable handles: accessible names, labels, route paths, `data-*` attributes. A value in a list or a table is found by its own label (its row and its column), never by its place (the last fact, the third cell), a CSS position or a generated class: an item added later moves the place.
- Drive only an instance this run started, on its own port; a shared dev server is not verified through.
- Evidence is the action and the resulting state, plus a read-back of any mutation; a final screenshot alone proves nothing.
- After a submit, the drive waits for a text that only the new page shows, in every state of that page, then reads the result: until the new page loads, the old one stays on screen, and a read made then checks the wrong page.
- **Visible proof for a PR** comes from the drive that proves the change, because the reviewer cannot run the app: a screencast when a flow changes (the drive's steps made into a video), a before/after of every page the diff reaches when the look changes (CSS, design system), a screenshot for any other visible change. When a review fix changes what a page shows, the drive runs again and its new visible proof replaces the old one in the PR body before anyone is asked to review again.
- The VPS has no ffmpeg: a screencast there is a captioned slideshow of the drive's screenshots, never loose stills.
- The map is the user's point of view; class names and code paths stay out of it, an agent discovers them at run time.
- **One drive per feature**, `features/<feature>.<ext>` beside `features/<feature>.md`, on the shared harness; never one file holding every feature, which every PR touching the map rewrites and rebases. A drive asserts each check and prints one line per check, `PASS <check>` or `FAIL <check>: <what it saw>`, then the evidence path.
