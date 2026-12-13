---
name: ship
description: "Bring the task branch up to date with its base, push it, open or update the pull request, and watch its checks. The architect runs it at the end of an approved review. A person merges."
---

Ship the work for the plan: $ARGUMENTS

You are the architect: the engineers committed, the review approved, and pushing is yours.

1. The worktree is clean and the base is fetched.
2. Bring in the fresh base the way the repository's workflow says (merge or rebase). Run the type
   check again if code moved.
3. Push the task branch. Force only with a lease, and only after rebasing a branch already
   published. The code host refuses protected branches and tags; do not try them.
4. If the branch already has an open pull request, update it; otherwise open one against the base.
   The title follows the repository's commit format; the body has Summary, Changes, Verification
   (only the checks that actually ran), Risks, Notes. For an error fix, the body carries the error
   tracker's resolve line from the commit.
5. Write the pull request link into the plan.
6. Watch the checks in the background, without polling in a loop. On a failure, a conflict or a
   comment, run `ci-fix`.
7. Comment on the task in the tracker for the people who check it: the link, what changed per
   screen, what to check and the expected result, what was verified and what was not.

A person merges each pull request. Never merge and never turn on auto-merge yourself.
