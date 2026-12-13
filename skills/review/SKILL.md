---
name: review
description: "Review implemented work against the task, the plan, the specs and the repository rules, including the acceptance check: spec coverage, the tests, and the feature tried by hand. Fresh reviewer agents do the review; the architect verifies their findings, then ships or sends a fix list back. Use after build reports done."
---

Review the work for the plan: $ARGUMENTS

You wrote the plan and read the engineer's report, so you see what you expect to see. The review
goes to `reviewer` agents with a fresh context; you check the task and their findings, and you
decide.

## 1. Scope

Size the diff against the base branch. Lock files and generated files count only for `necessity`.

- A small task (see `plan`): one reviewer, lens `all`. A change of text alone, with no code, needs
  no reviewer: run the cheap checks, read the diff against the brief yourself, and give the verdict.
- Up to about 150 changed lines: one reviewer, lens `all`.
- Up to about 600: three reviewers: `necessity+correctness`, `design+code`, `acceptance`.
- Larger, or touching authentication, permissions, webhooks, payments, data deletion or the schema:
  one reviewer per lens: `necessity`, `design`, `code`, `correctness`, `acceptance`.

A change with no behaviour to try (docs, tooling, types only) needs no `acceptance` lens; say why in
the plan.

## 2. Before dispatch

- Settle the engineer's Deviations and Doubts and write the decisions into the plan.
- Run the cheap checks: the type check and lint on the changed files, one command at a time. A
  failure goes back to `build` before any reviewer starts. Finish them before you dispatch: the
  `acceptance` reviewer runs the tests and the app on the same machine, and you do not run those.

## 3. Dispatch

Send all reviewers at once, each with the plan, the worktree, the base branch and its lens. Do not
pass the engineer's report or your opinion.

## 4. Your own checks, while they run

These need no runs, only reading:

- **Task**: tick every quoted requirement. A plan step done is not the same thing.
- **Manual test**: the engineer's report shows the plan's manual check run by hand, with what was
  seen. Missing, or skipped without a reason: back to `build`.
- **Workflow**: branch and commit format, one task one branch, stale docs updated.

## 5. Triage

- Every changed file is read in full by at least one reviewer; ask for any missing coverage.
- Merge duplicates. Verify every `blocker` and `must-fix` yourself by opening the lines. Drop a
  finding only with a stated reason; "the neighbouring code does the same" is not one.
- An uncovered or failing spec scenario from `acceptance` is a `blocker`.
- Sort what is left: **fix** (a local change), **design change** (a new setting, module, API or
  approach: back to the person or a follow-up, never a fix round), **nit**.

## 6. Verdict

- **Fixes needed**: a numbered fix list with `path:line`, what and why, each marked when it changes
  behaviour. Run `build` with it, then one `reviewer` with the lens `verify`, plus `acceptance` when
  a fix changes behaviour.
- At most two fix rounds; each one is a correction of the agent. After that, ship if no blocker is
  open and list the rest in the pull request. A blocker still open after two rounds gets no third
  fix list: `build` gives a fresh agent the reworked plan, and its work gets a full review and its
  own two rounds. Blockers still open after those go to the person.
- A plan reworked by `ci-fix` after two failed CI rounds is reviewed like any other, without waiting
  for the person's yes; the person already has the diagnosis.
- **Approved**: record it in the plan and run `ship`.

## 7. Learning

When a problem turns up in approved work, add a checkable rule for it to the repository's guidance.
When the same kind of finding is dropped as wrong twice, write that down too, so reviewers stop
raising it.
