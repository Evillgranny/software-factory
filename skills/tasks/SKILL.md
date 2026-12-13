---
name: tasks
description: "Carry a feature from a request to tasks that can be built: the pm writes the scenarios and every task (design, backend, frontend, copy), the designer builds the screens, and the pm unblocks each task once its design, API and spec are ready. Use when a feature needs scenarios or design before code."
---

Prepare the feature: $ARGUMENTS

| Step | Agent | Reads | Writes |
| --- | --- | --- | --- |
| Scenarios and tasks | `pm` | every repository, the design, the tracker | the tracker |
| Screens | `designer` | its task, the design-system library | its working design files |
| Unblocking | `pm` | the design, the code, the spec | the tracker |

1. **Scenarios and tasks.** Dispatch `pm` with the request. It returns the scenarios, the spec draft
   and the tasks it created (design, backend, frontend, copy) with their dependencies. Bring its
   product questions to the person before going on.
2. **Spec.** If the feature has no spec, the draft reaches the repository through `plan` and `build`
   as a pull request a person approves. If only people may commit specs there, a person commits it.
3. **Design.** Dispatch `designer` with the design task. A person accepts or adjusts the frames.
4. **Backend and copy.** Their tasks go through `plan` → yes → `build` → `review` → `ship`.
5. **Unblock.** Dispatch `pm` to check each blocked task: the frames it links are accepted, and the
   API it uses exists and matches the spec and the screens field by field. A task opens only when
   both hold; otherwise the pm names what is missing and who owns it.
6. **Frontend.** Its task goes through the usual cycle; the `acceptance` lens of `review` tries the
   feature against the spec.
