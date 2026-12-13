# Repository workflow

Example document for a gitflow repository: features branch off `develop`, `develop` deploys to
staging, releases are merged into `main` and tagged, and tags deploy to production. Replace it with
your own model.

## Branches

- Task branch: `<type>/<slug>` from a fresh `origin/develop`, where `<type>` is `feat`, `fix` or
  `chore`.
- One task, one branch, one pull request. More work on the same task is more commits on that
  branch.
- Each task works in its own git worktree, never in the main checkout. Copy the untracked `.env*`
  files into a new worktree.
- Never `git stash`: stashes are shared by every worktree. Save a patch file instead.

## Commits

- Conventional Commits: `<type>(<scope>): <imperative summary>`.
- No tool credits or co-author trailers unless the team wants them.

## Pull requests

- Target `develop`. Sections: Summary, Changes, Verification, Risks, Notes. Report only the checks
  that actually ran.
- Agents open pull requests and never merge them. A person merges each one.
- `main` and tags are closed to agents by rulesets (see the factory's
  `permissions/github/`), so a release always passes through a person.

## Plans

- Plans live in `${FACTORY_PLANS:-~/.factory/plans}/<repository>/<task>.md`, outside the
  repository.
