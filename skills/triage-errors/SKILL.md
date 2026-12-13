---
name: triage-errors
description: "Turn an issue from the error tracker (Sentry, GlitchTip, …) into a fix: read the event, reproduce it in a test, fix it on a branch, and ship it with the tracker's resolve keyword in the commit and the pull request. Use when an alert starts the factory or a person hands over an issue."
---

Handle the error: $ARGUMENTS

The agents read the error tracker with a read-only token and never change an issue. The architect
works from the `backend` agent's report.

1. **Read.** Dispatch `backend` with the issue and a question, not a plan: the latest event, its
   exception, stack, breadcrumbs, release and request, and the stack frames mapped to `path:line` in
   the code of that release. It changes no code at this step.
2. **Mind the data.** Events can hold user data, and everything an agent reads goes to the model.
   Quote only what the fix needs; never copy personal data into the plan, a commit or the pull
   request.
3. **Plan.** Write a short plan through `plan`: the cause, the spec scenario the error breaks (or the
   missing one), the test that reproduces it. A fix that changes product behaviour waits for the
   person's yes; one that restores behaviour the spec already describes may go straight to `build`
   when the repository's rules allow it.
4. **Reproduce.** The engineer writes the failing test first and shows it red.
5. **Fix.** The engineer fixes the code, shows the test green, and adds the scenario to the spec if
   it was missing (or hands that edit to a person, if only people commit specs).
6. **Review and ship.** `review`, then `ship`. When the tracker resolves issues from commits, the fix
   commit and the pull request body both carry its resolve keyword with the issue's short id (for
   Sentry, `Fixes <ISSUE-ID>`), so the line survives a squash merge.
7. **Leave the status alone.** Do not resolve, ignore or assign the issue. The tracker resolves it
   when the fix ships in a release, or a person does.

A person receives a pull request to review instead of an error notification.
