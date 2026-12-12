---
name: task-chain
description: Carry a feature through the chain before code: analyst (reads code, writes scenarios) → designer (reads the analysis, builds screens in Figma working files) → project manager (checks the mockup and the backend API against the spec, then unblocks the frontend task). Use when a feature needs analysis and design before implementation.
---

Run the chain for: $ARGUMENTS

Each step names what the agent reads and where it may write. The permissions in the services enforce the write side; the read side is what each agent needs to do its step.

| Step | Agent | Reads | Writes |
| --- | --- | --- | --- |
| 1 | `analyst` | the code, the task, existing specs | the tracker: scenarios, gaps, criteria, the design task |
| 2 | `designer` | the analysis in the tracker, the design library | Figma working files; a comment in its task |
| 3 | `pm` | Figma frames, the backend code, the spec | the tracker: tasks, links, blockers |

1. **Analysis.** Dispatch `analyst` with the task. Wait for the scenarios and the gaps. If it raised product questions, bring them to the person before going on.
2. **Spec.** If the feature has no spec, turn the analyst's draft into `docs/specs/<feature>.md` through `plan` and `build`, so it reaches the repository by a pull request a person approves. If the repository restricts pushes to `docs/specs/**` (see `docs/permissions/github/app-permissions.md`), an agent's push of a spec change is refused: hand the draft to a person, who commits it.
3. **Design.** Dispatch `designer` with the design task. Wait for the frame links. The designer, a person, accepts or adjusts the frames in the working file.
4. **Tasks.** Dispatch `pm` to write the backend and frontend tasks with every link, the backend task blocking the frontend one.
5. **Backend.** The backend task goes through `plan` → yes → `build` → `review` → `ship` as usual.
6. **Unblock.** Dispatch `pm` again to check both conditions:
   - the frames the frontend task links are accepted;
   - the backend API exists and matches the spec and the mockup field by field.
   Only when both hold does the frontend task become unblocked. Otherwise the report names what is missing and who owns it.
7. **Frontend.** The frontend task goes through the usual cycle, and `qa` checks the feature on staging against the spec before the release.
