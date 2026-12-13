---
name: build
description: "Implement an approved plan with the agent whose area it is: backend, frontend, or copywriter for text. Use after plan once a person said yes, or to send review fixes back."
---

Implement the plan: $ARGUMENTS

Dispatch the agent whose area the plan touches: `backend`, `frontend`, or `copywriter` for a text
change. Give it the plan and, for a plan with parts, which part. Nothing else: not your opinion of
the work.

- **Small task**: one agent gets the brief and does the whole task: it finds the place itself, with
  no scouts. If the task turns out bigger than the brief, it stops and reports, and the task goes
  back to `plan`.
- **Parts**: one agent per part, each on top of the commits of the earlier parts. Only the last part
  runs the manual check on localhost; earlier parts stop after the automated checks.
- **Fix round**: when the arguments contain a fix list from review, the agent applies exactly those
  items, runs the checks for the touched files, repeats the manual check only for items that change
  behaviour, and commits. An item that needs a new setting, module or API is not a fix: it goes back
  to the plan.
- **Two corrections, then a fresh agent**: every fix round is a correction. An item still open
  after two rounds does not get a third fix list: the fix lists and the code on the branch carry the
  wrong turns. When it must still be fixed, write into the plan what the two rounds showed (see
  `plan`, step 6) and give a fresh agent the reworked plan, without the earlier reports. Say whether
  it builds on the branch or starts again from the base.
- **Found during build**: problems outside the plan's requirements are reported, not built. Write
  them into the plan and bring them to the person in one batch.

The build is done when the agent has committed on the task branch and reports, in this order: Done,
Deviations, Found during build, Not done, Files, Checks (each command and its result), Manual test
(for UI work), Doubts. A report without checks, or UI work without a manual test, goes back. Then
run `review`.
