---
name: audit-sessions
description: Weekly audit of agent work. Sample session logs at random, find the human corrections and the wasted tool calls, name their causes, and open pull requests that change a specific prompt, skill, tool description or permission. Run by the auditor agent; a person merges.
---

Audit the sessions of: $ARGUMENTS (default: the last 7 days)

## 1. Sample
- List the session logs of the period. For Claude Code they are JSONL files under `~/.claude/projects/<project>/`; it deletes logs older than `cleanupPeriodDays` (30 by default), so audit at least monthly.
- Pick about five sessions at random, weighted by nothing. A random sample shows ordinary work; memory keeps only the loudest failures.

## 2. Corrections
In each session, find where a person corrected an agent:
- rejected or changed a plan;
- rewrote or reverted the agent's code;
- repeated the same request;
- sent a task back after review or QA.

For each, write the cause in one line, from this list or a new one:
- a gap in the spec;
- an ambiguous step in a skill;
- a missing tool, or a permission the agent lacked;
- the task went to the wrong agent;
- the prompt asked for something the tools cannot do.

The person's own words often name the cause; quote at most one short line.

## 3. Waste
Count, per session:
- tool calls that failed, and the same error several times in a row;
- redundant calls: a file read again without a change, a search that found nothing, a check run twice.

For a repeated error, find what would have prevented it: a clearer tool description, a format example, a check in the tool itself.

## 4. Group
Put the causes from all sessions side by side. A cause seen once is a note in the report. A cause seen in two or more sessions becomes a proposal.

## 5. Propose
For each proposal, one pull request that changes one file, to the repository that holds the installed prompts (the project itself when the kit was installed into it):
- a prompt in `.claude/agents/`, a skill in `.claude/skills/`, a tool description, or `docs/permissions/`;
- the body: the cause, the sessions it was seen in (by file and line, no quotes of secrets or personal data), the change, and what it should prevent.

Examples:
- Three sessions where work came back after an approved review because nobody had tested it by hand on staging → a step in `review` that rejects work without a QA report.
- An agent passes a date in the wrong format to the task-search tool every time → the tool's description gets the format and an example; the agent's prompt stays.

## 6. Report
A short report: the sessions sampled, the corrections with causes, the waste counts, the notes, and the links to the pull requests. Never merge them.
