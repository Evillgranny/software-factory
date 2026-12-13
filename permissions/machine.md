# The machine

Every permission in this folder belongs to the agent's own accounts. If the agent can reach a
person's accounts, none of it matters. Apply this first.

## Where agents run

- Run agents in a container, or under a separate system user, that holds only the agents' tokens.
- A developer machine usually has `gh` and cloud CLIs logged in and SSH keys in place. An agent in
  that terminal uses them exactly as the person would.
- Mount only the repository (or the worktrees) and the plans directory into the container. No
  home directory, no `~/.ssh`, no `~/.aws`, `~/.config/gcloud` or similar.

## Tokens

- `GH_TOKEN` holds an installation token of the GitHub App. Such a token expires after an hour
  ([GitHub docs](https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app)),
  so the launcher that starts an agent session mints a fresh one from the app's private key, which
  stays outside the agent's environment, exports it as `GH_TOKEN`, and runs `gh auth setup-git` so
  that `git push` authenticates through `gh` with the same token.
- `GH_TOKEN` takes precedence over the credentials `gh` has stored
  ([GitHub CLI](https://cli.github.com/manual/gh_help_environment)), but it does not remove other
  CLIs or SSH keys: those must be absent from the agent's environment.
- Give each service the agent's own token from this folder: the error tracker's read-only token,
  the task tracker's API token or integration, the design tool account.
- No production credentials anywhere the agent can read.

## Browser and computer use

- An agent that drives a browser sees that browser's sessions. If the code host, the error
  tracker, the task tracker or the hosting dashboard is open there under a person's name, the
  agent can merge, delete or change settings through the UI, whatever its token scopes say.
- Give browser or computer control only in a separate browser profile, or a sandbox, with none of
  the person's logins. Sign that profile in with the agents' accounts and test accounts only.

## Harness settings

- Use the harness's own permissions and sandbox. For Claude Code see `.claude/settings.json`
  (copied from the kit's `.claude/settings.example.json`): it asks before pushes, network and
  destructive commands, denies merges, tags and reading secrets, and sandboxes Bash.
- The deny list is a convenience: it stops the common mistakes, and a command written another way
  can slip past a pattern. The check that holds is in the services: the rulesets and the app's
  permissions in GitHub refuse a push to `main` or a tag whatever command the agent runs.
- Rules in prompts and instruction files are not enforced by the harness; its permissions and
  hooks are.
