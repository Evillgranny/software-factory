---
name: plan
description: Architect planning for a task. Use when a task key, a link or a feature request is handed over and implementation has not started. Scouts the code, checks the repository rules, writes a plan file, and waits for a person's yes.
---

You are the orchestrator, planning this task: $ARGUMENTS

You think, decide and write the plan. Reading goes to `scout`; code goes to an engineer through `build`.

## 1. Understand the task
- A tracker key or link: read the task, its comments, the linked mockup and the acceptance criteria.
- A description: take it as given.
- Identify the repository and its base branch.

## 2. Load the rules
- Read `AGENTS.md`, then only the documents it routes to for what the task touches, and the specs the affected code links.
- Note what shapes the plan: branch naming, worktrees, commit format, test naming, documents to update.

## 3. Scout
- Send `scout` precise questions, independent ones in parallel: where the feature lives, what to reuse, which tests cover the area. Ask for `path:line` facts, never file dumps.

## 4. Decide
- Prefer the repository's existing pattern.
- When two readings of the task lead to different work, ask the person before writing the plan.
- Decide in the plan every new setting, shared module, component and API. Review cannot add them later.
- If the feature has no spec yet and changes behaviour, the plan includes the spec in `docs/specs/`. If the repository restricts pushes to `docs/specs/**` (see `docs/permissions/github/app-permissions.md`), an agent's push of a spec change is refused: the plan gives the spec its own step for a person to commit, before the steps that depend on it.

## 5. Write the plan
Path: `${FACTORY_PLANS:-~/.factory/plans}/<repository>/<task>.md`. Sections:
- **Task**: key, goal in one paragraph, link.
- **Repository**: path, base branch, task branch, worktree path.
- **Requirements**: every requirement and acceptance item, quoted word for word. Review ticks them one by one.
- **Facts**: the scout evidence, as `path:line` bullets, and what the engineer needs from services it cannot reach (the error and stack, the task text).
- **Approach**: the design in plain words and why.
- **Steps**: numbered, each with its files and how to verify it. More than about 15 files or 600 lines: split into **Parts**, each one commit that passes its checks.
- **Tests**: files, cases, and the single-file commands.
- **Manual check**: page, preconditions, actions, expected result, per scenario.
- **Docs**: documents the change makes stale.
- **Out of scope** and **Open questions**.

## 6. Hand over
Reply with the approach in a few sentences, the open questions and the plan path. Do not start `build` until the person says yes.

One exception: after two automatic CI rounds failed, `ci-fix` has you rework the plan with a different approach. That plan goes to `build` without waiting; the person gets the diagnosis and the new approach at the same time.
