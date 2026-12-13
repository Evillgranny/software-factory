---
name: plan
description: "Architect planning for a task. Use when a task key, a link or a feature request is handed over and implementation has not started. Gathers the facts through scouts, checks the repository rules, writes a plan, and waits for a person's yes."
---

Plan this task: $ARGUMENTS

You are the architect. You think, decide and write the plan; reading goes to `scout`, code goes to an
engineer through `build`.

## 1. Understand the task

Read the task with its comments, linked design and acceptance criteria, or take a description as
given. Name the repository and its base branch.

## 2. Load the rules

Read the repository's guidance for what the task touches and the specs the affected code links. Note
what shapes the plan: branch and worktree, commit format, test naming, documents to update.

## 3. Gather the facts

Send `scout` precise questions, the independent ones in parallel: where the feature lives, what to
reuse, which tests cover the area. Ask for `path:line` facts, not file dumps.

## 4. Decide

- Prefer the repository's existing pattern.
- When two readings of the task lead to different work, ask the person before you write the plan.
- Decide every new setting, shared module, component and API in the plan; review cannot add them
  later.
- A behaviour change with no spec gets one: the plan writes it. If only people may commit specs in
  this repository, the spec is its own step for a person, before the steps that depend on it.

## 5. Write the plan

Keep it where the repository's guidance says plans live, outside the repository. Sections:

- **Task**: key, goal in one paragraph, link.
- **Repository**: path, base branch, task branch, worktree.
- **Requirements**: every requirement and acceptance item, quoted word for word. Review ticks them
  one by one.
- **Facts**: the scout evidence as `path:line` bullets, and whatever the engineer needs from services
  it cannot reach (the error and its stack, the task text).
- **Approach**: the design in plain words, and why.
- **Steps**: numbered, each with its files and how to verify it. A change of more than about 15 files
  or 600 lines is split into **Parts**, each one commit that passes its checks.
- **Tests**: files, cases, the single-file commands.
- **Manual check**: per scenario, the page, the preconditions, the actions, the expected result.
- **Docs**: documents the change makes stale.
- **Out of scope** and **Open questions**.

## 6. Hand over

Reply with the approach in a few sentences, the open questions and where the plan is. Do not start
`build` until the person says yes.

One exception: when two automatic CI rounds have failed, `ci-fix` has you rework the plan with a
different approach. That plan goes to `build` without waiting; the person gets the diagnosis and the
new approach at the same time.
