---
name: triage-sentry
description: Turn a Sentry issue alert into a fix. Read the event, reproduce the crash in a test, fix it in a branch, and ship it with `Fixes <ISSUE-ID>` in the commit message and the pull request so Sentry resolves the issue when the fix ships. Use when the alert webhook starts the factory or a person hands over a Sentry issue.
---

Handle the Sentry issue: $ARGUMENTS

The alert rule sends a webhook with the event and the issue link to the service that starts the agents. The token reads events (`event:read`, `project:read`, `org:read`) and cannot change or delete issues. Only `backend` has the Sentry tools; the orchestrator works from its report.

1. **Read.** Dispatch `backend` with the issue link and the question, not a plan: get the issue and its latest event (the exception, the stack trace, the breadcrumbs, the release, the request), map the frames in the stack to `path:line` in the repository at that release, and report them without changing code.
2. **Check the data.** Events can hold user data, and everything the agents read goes to the model. Quote only what the fix needs; never copy personal data into the plan, a commit or the pull request.
3. **Plan.** Write a short plan with `plan`: the cause, the spec scenario the crash breaks (or the missing scenario), and the test that reproduces it. A fix that changes product behaviour waits for the person's yes like any plan; a fix that restores the behaviour the spec already describes can go straight to build if the repository's rules allow it.
4. **Reproduce.** The engineer (`backend` or `frontend`) writes the failing test first and shows it red.
5. **Fix.** The engineer fixes the code, shows the test green, and adds the scenario to the spec's "Checked by" table if it was missing. If the repository restricts pushes to `docs/specs/**` (see `docs/permissions/github/app-permissions.md`), the spec edit goes to a person: the engineer reports the change and the person commits it.
6. **Review and ship.** `review`, then `ship`. The fix commit message and the pull request body both contain `Fixes <ISSUE-ID>` (the short id, for example `BOOKING-3F`): Sentry reads commit messages, and the line must survive a squash merge.
7. **Leave the status alone.** Do not resolve, ignore or assign the issue. Sentry links the commit and resolves the issue when the merged commit is part of a release.

A person receives a pull request to review instead of an error notification.
