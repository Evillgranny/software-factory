---
name: review
description: Review implemented work against the task, the plan, the specs and the repository rules. Fresh reviewer agents read every changed file; the orchestrator verifies their findings and the manual test, then ships or sends a fix list back. Use after build reports done.
---

Review the work for the plan at: $ARGUMENTS

You wrote the plan and read the engineer's report, so you see what you expect to see. Code review goes to `reviewer` agents with a fresh context; you check the task, the manual test and their findings, and you decide.

## 1. Scope
- `git diff --stat origin/<base>...HEAD` in the worktree.
- Up to about 150 changed lines: one reviewer, lens `all`. Up to about 600: two, `necessity+correctness` and `design+code`. Larger, or touching authentication, permissions, webhooks, payments, data deletion or the schema: four, one per lens.
- Lock files and generated files count only for `necessity`.

## 2. Dispatch
Settle the engineer's Deviations and Doubts first and write the decisions into the plan. Then send all reviewers in one message, each with the plan path, the worktree, the base branch and its lens. Do not pass the engineer's report or your opinion.

## 3. Your own checks, while they run
- **Task**: tick every quoted requirement. A plan step done is not the same thing.
- **Spec**: every scenario the change touches has a test.
- **QA**: when the repository deploys a preview for each pull request, a feature needs QA's report on that preview, and it accepts the work. Without previews, QA checks the feature on staging after the merge to `develop` and before the release; the review does not wait for it.
- **Manual test**: the report shows the plan's manual check run by hand with observed results. Missing or skipped without reason: back to `build`.
- **Workflow**: branch and commit format, one task one branch, stale docs updated.
- **Cheap checks**: type check and lint on the changed files, one command at a time.

## 4. Triage
- Every changed file must be read in full by at least one reviewer; ask for missing coverage.
- Merge duplicates. Verify every `blocker` and `must-fix` yourself by opening the lines. Drop a finding only with a stated reason; "the neighbouring code does the same" is not one.
- Sort what is left: **fix** (local change), **design change** (new setting, module, API or approach: back to the person or a follow-up, never a fix round), **nit**.

## 5. Verdict
- **Fixes needed**: a numbered fix list with `path:line`, what and why, marked when it changes behaviour; run `build` with it, then one `reviewer` with lens `verify`.
- At most two fix rounds. After that, ship if no blocker is open and list the rest in the pull request; open blockers go to the person.
- Exception: a plan reworked by `ci-fix` after two failed CI rounds is reviewed like any other, without waiting for the person's yes; the person already has the diagnosis.
- **Approved**: record it in the plan and run `ship`.

## 6. Learning
When a problem turns up in approved work, add a checkable rule for it to the repository's docs. When the same kind of finding is dropped as wrong twice, write that down too, so reviewers stop raising it.
