# GitHub: the agent's app and rulesets

The agent needs its own identity. Under a person's token GitHub sees the person, and a merge ban is
only a request in a prompt. A GitHub App has its own narrow permissions and short-lived tokens, and
takes no seat in the organisation.

Docs: [GitHub App or token](https://docs.github.com/en/apps/creating-github-apps/about-creating-github-apps/deciding-when-to-build-a-github-app),
[rules in rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets).

## 1. Create the app

Settings → Developer settings → GitHub Apps → New GitHub App (in the organisation that owns the
repository).

Repository permissions:

| Permission | Access | Why |
| --- | --- | --- |
| Contents | Read and write | Push to its own branches |
| Pull requests | Read and write | Open and update pull requests |
| Checks | Read | See CI results |
| Actions | Read | Read job logs |
| Metadata | Read | Required by GitHub |
| Workflows | **No access** | Without it GitHub rejects any push that changes `.github/workflows`, so the agent cannot rewrite the pipeline ([changelog](https://github.blog/changelog/2020-04-07-github-apps-workflow-permission)) |
| Administration, Secrets, Environments | No access | Settings stay with people |

Install the app only on the repositories the agents work in. Give the agents an installation token,
not a person's token, in `GH_TOKEN` (see `../machine.md`).

If the agents should rerun failed jobs themselves, Actions needs write access; that also lets them
cancel runs. Decide which you prefer.

## 2. Rulesets

Settings → Rules → Rulesets → New ruleset → Import a ruleset:

- [`ruleset-main.json`](ruleset-main.json): on `main`, Restrict updates, Restrict deletions, Block
  force pushes, Require a pull request before merging. Bypass: the repository admin role only.
- [`ruleset-tags.json`](ruleset-tags.json): on all tags, Restrict creations, updates and deletions,
  with the same bypass list.

The app is not on the bypass list, so `main` and tags are closed to it while `develop` stays open.
If code should reach `develop` only through a person as well, import `ruleset-main.json` again,
rename it and change the target to `refs/heads/develop`: the agent then writes only to its own
branches and opens pull requests.

Check the bypass list after import: `actor_id` 5 is the built-in admin repository role. Make sure
only people hold it.

## 3. Specs only through people (optional)

To let only people change specs, add a push ruleset with **Restrict file paths** on
`docs/specs/**` and the same bypass list. Agents can still propose spec changes, but the push of a
commit that touches the specs is refused unless a person makes it.

## 4. Production secrets

See [environment-production.md](environment-production.md).
