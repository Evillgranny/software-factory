---
name: ship
description: Bring the task branch up to date with its base, push, open or update the pull request, and hand it to the CI watch. Runs at the end of an approved review. Never merges.
---

Ship the work for the plan at: $ARGUMENTS

1. In the worktree: `git status` is clean; `git fetch origin`.
2. Bring in the fresh base the way `docs/agents/repository-workflow.md` says (merge or rebase). Re-run the type check once if code moved.
3. Look for an open pull request of this branch (`gh pr list --head <branch> --state open`). If one exists, update it; open a new one only when none exists.
4. Push the task branch. `--force-with-lease` only after a rebase of a published branch; never plain `--force`. You cannot push to protected branches or tags, and you do not try.
5. Open or edit the pull request against the base branch: the title in the repository's commit format, a body with Summary, Changes, Verification (only checks that actually ran), Risks, Notes.
6. Write the pull request URL into the plan.
7. Hand it to a watch: `gh pr checks <pr> --watch --fail-fast` as a background command. On a failure run `ci-fix`. Never poll in a loop.
8. Comment on the task in the tracker for the people who check it: the link, what changed as behaviour per screen, what to check and the expected result, what was verified and what was not.

Never merge, never enable auto-merge. A person merges each pull request.
