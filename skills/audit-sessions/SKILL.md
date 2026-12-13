---
name: audit-sessions
description: "Audit the user's recent agent sessions: sample them at random, find where the user corrected an agent or work went wrong and why, count failed and wasted tool calls, and propose specific changes to prompts, skills, tools or permissions. Run by the auditor on the schedule the user sets; the user accepts or rejects each proposal."
---

Audit the sessions of: $ARGUMENTS (default: since the last audit)

## 1. Sample

The period starts where the last audit ended: its report and its proposal pull requests state the
period they covered. With no earlier audit, take the last two weeks.

Pick about five sessions of the period at random, weighted by nothing. A random sample shows
ordinary work; memory keeps only the loudest failures. The harness deletes old session logs after a
while, so the audits must come often enough to cover the gap.

## 2. Corrections

In each session, find where the user corrected an agent: a rejected or changed plan, rewritten or
reverted work, the same request repeated, a task sent back after review. Find too where work went
wrong and nobody said so: a check skipped, a claim not verified, a result the user had to redo.

For each, the cause in one line:

- a gap in the spec or the task;
- an unclear step in a skill;
- a missing tool, or a permission the agent lacked;
- the job went to the wrong agent;
- the prompt asked for something the tools cannot do.

The user's own words often name the cause; quote at most one short line.

## 3. Waste

Per session, count the tool calls that failed, the same error several times in a row, and redundant
calls: a file read again without a change, a search that found nothing, a check run twice. For a
repeated error, find what would have prevented it: a clearer tool description, an example of the
format, a check in the tool itself.

## 4. Group

Put the causes from all sessions side by side. A cause seen once is a note in the report. A cause
seen in two or more sessions becomes a proposal.

## 5. Propose

One proposal, one change: a prompt, a skill, a tool description, a repository rule or a permission.
Open it as a pull request to the repository that holds the file, or put it in the report when the
change belongs somewhere you cannot write. Each states the period of the audit, the cause, the
sessions it was seen in (by session and place, never a quoted secret or personal data), the change,
and what it should prevent.

A scheduled run has nobody to answer a permission prompt, so it cannot push or open a pull request.
There, commit each proposal to its own local branch and name the branches in the report; a person,
or the next interactive session, pushes them and opens the pull requests.

Examples:

- Work came back after an approved review three times because nobody had tried it by hand → the
  `review` skill rejects UI work without an acceptance report.
- An agent passes a date in the wrong format to the tracker's search tool every time → the tool's
  description gets the format and an example; the agent's prompt stays as it is.

## 6. Report

A short report: the period covered, the sessions sampled, the corrections with their causes, the
waste counts, the notes, and the links to the proposals (or their local branches). The user accepts
or rejects each one; you never merge.
