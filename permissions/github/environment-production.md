# GitHub: the production environment

Production database credentials and deploy keys live in the hosting settings and in the secrets of
the `production` environment in GitHub Actions. An agent must see them neither in the code nor in
CI. Docs: [deployments and environments](https://docs.github.com/en/actions/reference/workflows-and-actions/deployments-and-environments).

Settings → Environments → `production`:

1. **Deployment branches and tags**: Selected branches and tags → add `main` and the tag pattern
   your releases use (for example `v*`). A job from any other branch cannot use the environment.
2. **Required reviewers**: add the people who release. A job gets the environment's secrets only
   after one of them approves it. Do not add the agent's app or a bot.
3. **Prevent self-review** if the reviewers also push.
4. **Environment secrets**: put the production secrets here, not in repository secrets. Repository
   secrets are available to every workflow run, including runs on the agent's branches.

Staging gets its own environment with its own, separate database and keys. The agent may deploy to
staging; staging credentials must not reach production data.

On the hosting side, keep production credentials out of anything the agent's machine can read:
no `.env` with production values in the repository or in the agent's container.
