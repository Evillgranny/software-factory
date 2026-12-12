---
name: build
description: Implement an approved plan with an engineer agent (backend or frontend). Use after plan once a person said yes, or to send review fixes back to the engineer.
---

Implement the plan at: $ARGUMENTS

Dispatch the engineer whose area the plan touches (`backend`, `frontend`, or one per part when a plan has both). Give it the plan path and, for a part, which part. Nothing else: not your opinion of the work.

- **Parts**: one engineer per part, each on top of the commits of the earlier parts. Only the last part runs the manual check on localhost; earlier parts stop after the automated checks.
- **Fix round**: when the arguments contain a fix list from review, the engineer applies exactly those items, runs the checks for the touched files, repeats the manual check only for items that change behaviour, and commits. An item that needs a new setting, module or API is not a fix: it goes back to the plan.
- **Found during build**: problems outside the plan's requirements are reported, not built. Write them into the plan and bring them to the person in one batch.

The build is done when the engineer reports, in this order: Done, Deviations, Found during build, Not done, Files, Checks (each command and result), Manual test (for UI work), Doubts. A report without checks or, for UI work, without a manual test goes back.
