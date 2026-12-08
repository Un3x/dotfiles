# Red-green-commit

- **First action of this phase**: copy the plan's step list verbatim into your todo list, one todo per step — paraphrasing the plan is how steps get silently dropped
- A step that only removes dead code (`remove <what>` in the plan) skips 1–4: remove, run the related tests, then 5–8.
- A step that changes structure with behaviour unchanged (`refactor <what>` in the plan) skips 1–4: refactor with the existing tests green before and after, then 5–8.
- A step the plan gives a test (§ When a step gets a test) follows the **red-green-commit** cycle; any other step skips 1–4: change the code, run the related tests, then 5–8:
  1. **Red**: Write the failing test(s) specified in the plan step. Expected values come from an independent source (a known literal, a worked example, the spec), never recomputed the way the code does. When an outside rule drives the change (a provider's calendar, a publication date, a threshold), one example per real case the rule produces, the why in its name. A test proves what the change does. It never asserts that code the diff removed is gone (a comment, a field, a method): the diff shows that. A test that is no unit test (CSS, JS) is the red its plan names: a system test, or a `/verify` check that fails before the change. A fix that stops a wrong effect tests that effect, in the case that motivated it (the email sent once). No spy (`have_received`) on a call whose result another assertion already checks (the record it creates, the request it sends)
  2. Run the test — confirm it fails for the expected reason (not a typo/syntax error)
  3. **Green**: Implement the minimum code needed to make the test pass
  4. Run the test — confirm it passes. Then the two-edit check: a hand mutation of the behaviour the step adds (revert its key line, flip its condition) turns the test red, then undo it; an internals-only change keeps it green. A test that survives the mutation is hollow and reaches review as an important finding, so tighten it now
  5. **Refactor = less indirection, not fewer lines**: each test and each method reads top to bottom without jumping around. If this step wrote a pattern from the Readability list of [`review-checklist.md`](review-checklist.md) Pass 2, rewrite it. Never introduce an abstraction the plan doesn't name (a `shared_examples` or a `build_x` memo reader is readability, not an abstraction); if one feels necessary mid-step, stop and flag it instead of improvising. Re-run tests to confirm still green
  6. Run broader quality checks (rubocop, related test files)
  7. **Commit**: tests and implementation ship in the same commit, with the message written by the `commit` skill: the plan step is context the log reader does not have
  8. Update the session's Plan step
- **Spike exception**: If the plan was flagged as a spike during `/challenge`, the red-green cycle is optional — but note skipped tests in the plan file so review catches them.
- **A change the plan names but the step could do without gets its own commit**, before the commit that uses it: a boy-scout cleanup, a new hook in a base class, a rename. Folded into a feature commit, it reads as a required change.
- **Design tripwire**: when a plan step's design does not hold (the approved construct breaks a test or hides a failure), stop and flag it with what broke. Another construct comes in only on the planner's word, and one the plan's `Design:` line rejected only on the user's: the shape is the planner's call.
- **Scope tripwire**: the diff stops at the issue's scope, never at a line count. A change the plan did not name is listed in the PR body; a diff that outgrows a commit-by-commit read is said in the report, never split into a PR that ships half a functionality ([`slices.md`](slices.md)).
- **Mechanism tripwire**: when a fix needs one more mechanism the plan did not name (it had a session reset, now JS, now cache headers), stop and report it with the smallest fix you see that covers most cases; the planner decides. A bug fix that leaves rare cases out, each named on its own line in the PR body, is not half a functionality. The reviewer pays for every mechanism, and a partial fix stated openly beats a full one nobody can follow.
- If tests fail unrelated to the plan, note them and continue
- No blocking on flaky feature tests

## When a step gets a test

A test the agent writes from its own reading of the intent repeats the code it checks. A step starts with a failing test only when that test carries **intent from outside the code**:
- a reproduced bug, from its report, before the fix (a review finding included);
- a user flow the issue or the user describes, tested end to end as a system test;
- a public contract others use: an API, a CLI, a file format;
- cases the user gave in the issue, the plan or the conversation;
- a **risky case**: a bug there would touch money, access, data lost or exposed, or an outbound action (an email, a call to a provider), or go unnoticed (a background job, concurrency, time and expiry, a limit, a transition of a state machine).

Each test:
- is named as a business statement, readable as a spec (`a lapsed subscriber loses access at midnight`);
- goes through the public boundary (a use case, an endpoint, a CLI command, a module's public API), so it survives a refactor of the internals;
- mocks only what crosses the system boundary (the network, a third-party service, the clock), never one of our own classes.

For a risky case, the PR body lists the cases left untested, each with why it is untested, beside the covered ones, for the user to validate; the commit body stays the `commit` skill's pitch. A case is called « unchanged » only when the diff leaves its code path as it was. The test names show the covered ones.

An existing test that breaks with no behaviour change intended is reported in the PR body, with whether the test or the code is wrong; it is never adapted to pass. A test that only repeats the implementation is proposed for deletion in the PR body, never repaired.
