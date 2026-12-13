# Software factory

Agents, skills and permissions for a software factory: a set of agents that takes a task and
carries it to a pull request while a person makes the decisions. This is the kit described in the
article [You're right, I shouldn't have deleted your database](https://sugarmosh.com/blog/ai-agent-permissions)
([in Russian](https://sugarmosh.com/ru/blog/ai-agent-permissions)).

It installs as a Claude Code plugin. The prompts are plain Markdown, so the same roles and
procedures fit any harness (see [Other harnesses](#other-harnesses)).

Русская версия: [README.ru.md](README.ru.md).

## Install in Claude Code

From the shell:

```sh
claude plugin marketplace add Evillgranny/software-factory
claude plugin install software-factory@sugarmosh
```

Or inside a session:

```text
/plugin marketplace add Evillgranny/software-factory
/plugin install software-factory@sugarmosh
```

Claude Code v2.1.292 and later also take one command, `claude plugin install software-factory
--marketplace Evillgranny/software-factory`, and v2.1.275 and later the same inside a session with
`/plugin install`.

For a team, commit the `extraKnownMarketplaces` and `enabledPlugins` keys from
[.claude/settings.example.json](.claude/settings.example.json) to the project's
`.claude/settings.json`: whoever opens the project and trusts the folder is offered the plugin.

After install, everything carries the plugin's name:

- agents are `software-factory:architect`, `software-factory:scout` and so on;
- skills are `/software-factory:plan`, `/software-factory:build` and so on.

Start the main session as the architect:

```sh
claude --agent software-factory:architect
```

### What the plugin does not set

A plugin cannot change permissions, so these stay with you:

1. **Claude Code permissions and sandbox.** Copy
   [.claude/settings.example.json](.claude/settings.example.json) into the project's
   `.claude/settings.json` and narrow it to your commands. It asks before
   pushes, denies merges, tags and reading secrets, and sandboxes Bash.
2. **The services.** Apply [permissions/](permissions/) in your code host, task tracker, design tool
   and error tracker, starting with [the machine](permissions/machine.md). The agents' own accounts
   and tokens are what really limits them.
3. **The repository's guidance.** [AGENTS.md](AGENTS.md) and [docs/agents/](docs/agents/) are
   templates: describe your repository in them. Plans live outside the repository, in
   `~/.factory/plans/<repository>/` by default; the settings example lets the architect write there.
4. **The services' connections.** Agents that work with your task tracker, design tool, error
   tracker or browser use the MCP servers you connected to Claude Code. Their files do not pin
   server names; they inherit your connected servers, minus the tools the role must not have, and
   the service permissions decide what they may write.

## Give it to your agent

To set the factory up for a project, open it with your coding agent and tell it

> Read https://github.com/Evillgranny/software-factory, starting with BOOTSTRAP.md, and set the
> software factory up for this project.

[BOOTSTRAP.md](BOOTSTRAP.md) makes the agent ask which services you use, write the repository's
guidance from what it finds, and print a checklist of the permissions for you to apply. The agent
never changes permissions in your services itself: that is the part a person owns.

## Three layers

The factory has three layers that change at different speeds.

| Layer | What it is | Who changes it | How often |
| --- | --- | --- | --- |
| Permissions | What each agent can reach in the code host, the task tracker, the design tool, the error tracker, and on the machine | A person, in the services | Rarely |
| Prompts, skills, tools | How each agent does its work | People, with proposals from the auditor | Often |
| Tests and specs | What the product must do | People and agents, checked by CI | With the product |

Safety rests on the first layer. A rule in a prompt is a request; a permission in a service is a
check that holds whatever the model decides. So the prompts here describe the work, and the
dangerous actions are closed in [permissions/](permissions/).

## Roles

| Agent | Does | Reads | Writes | Model |
| --- | --- | --- | --- | --- |
| [architect](agents/architect.md) | Plans, hands out work, accepts results, pushes and opens the pull request; the main session | Everything, through scouts | Plans, task comments, pull requests | opus |
| [pm](agents/pm.md) | Scenarios, spec drafts and every task: design, backend, frontend, copy; unblocks them | Every repository, the design, the tracker | The tracker | opus |
| [designer](agents/designer.md) | Screens from the design system | Its task, the product design, the design library | Its working design files | opus |
| [scout](agents/scout.md) | Finds code and facts, returns `path:line` | Code, history, logs | Nothing | sonnet |
| [backend](agents/backend.md) | Server code and tests to an approved plan | Repository, the error tracker | The task branch | opus |
| [frontend](agents/frontend.md) | UI code and tests to an approved plan, tried on localhost | Repository, the design | The task branch | opus |
| [reviewer](agents/reviewer.md) | Reviews the diff with a fresh context; checks spec coverage and tries the feature by hand | Repository, the running app | Nothing | opus |
| [copywriter](agents/copywriter.md) | The text people read, in every locale, with the `seo` skill for public pages | Repository, the design | Text on the task branch | opus |
| [ci-fixer](agents/ci-fixer.md) | Triages a red pull request, fixes mechanical breakage | CI logs, repository | The task branch | sonnet |
| [auditor](agents/auditor.md) | On your schedule, learns from a sample of your sessions | Session logs, the prompts | Proposals: pull requests or a report | sonnet |

The roles that decide or produce what people read and run (architect, pm, reviewer, the engineers,
the designer, the copywriter) use the strongest model: a weak result there costs a review round or a
person's time, which is dearer than the model. Searching, CI triage and log reading follow clear
procedures and run on a cheaper one. In another harness, read `opus` as its strongest model and
`sonnet` as its mid tier.

Engineers, the copywriter and the ci-fixer commit on the task branch. The architect pushes task
branches; the auditor opens its own proposal pull requests (a scheduled run leaves them on local
branches, see below); a person merges every one.

## Skills

| Skill | When |
| --- | --- |
| [plan](skills/plan/SKILL.md) | A task arrives; size it, write a plan (a small task gets a brief) and wait for a person's yes |
| [build](skills/build/SKILL.md) | The plan or the brief is approved; an engineer or the copywriter implements it |
| [review](skills/review/SKILL.md) | The work is done; fresh reviewers check the diff, the tests and the behaviour |
| [ship](skills/ship/SKILL.md) | The review approves; push and open the pull request |
| [ci-fix](skills/ci-fix/SKILL.md) | CI fails, the branch conflicts, or someone comments on the pull request |
| [tasks](skills/tasks/SKILL.md) | A feature needs scenarios and design before code |
| [triage-errors](skills/triage-errors/SKILL.md) | An error-tracker alert arrives; reproduce, fix, open a pull request |
| [audit-sessions](skills/audit-sessions/SKILL.md) | On your schedule: learn from a sample of session logs |
| [seo](skills/seo/SKILL.md) | A public page needs its search fields and a check |

The cycle for a task: plan → a person's yes → build → review → ship. Only a person merges, each pull
request separately.

## How big is the task

The architect sizes every task before it plans. A small task touches one place, changes no behaviour
or API and leaves nothing to decide: a typo, a button label, a config value that changes no
behaviour (a URL, a label, a version). Scouts and a full plan would cost more than the change
itself. So a small task gets a brief of a few lines instead of a plan, one agent that does the whole
task, and one fresh reviewer. It still ends in a pull request that a person merges. When a small
task turns out bigger, the architect plans it in full. Every other task goes through the whole
cycle.

## Two corrections, then start fresh

When an agent has been sent back twice on the same issue, a third correction rarely helps: the fix
lists and the code on the branch carry the wrong turns. The architect stops that agent, writes into
the plan what the two rounds showed, and gives a fresh agent a better brief, which says whether to
build on the branch or start again from the base. Review fix rounds count as corrections. While the
approach stays the same, this needs no new yes from you, only a one-line note; a changed approach
comes to you as a design change. The same goes for the main session: after you have corrected the
architect twice on the same thing, its context is full of the wrong turns, so start a new session
(`/clear` in Claude Code) from the plan. The advice comes from
[Claude Code best practices](https://code.claude.com/docs/en/best-practices).

CI failures have their own count in `ci-fix`: two rounds on a failure change the approach. This rule
changes the agent, and when both apply, the new approach goes to a fresh agent.

## Run the auditor on a schedule

The auditor reads the session logs Claude Code keeps on your machine, so it runs there; a cloud
scheduled task works on a fresh clone and does not see them. Pick how often; the logs are deleted
after a while (30 days by default), so run it more often than that.

- **The Claude desktop app**: in the Code tab, open **Scheduled**, create a local task in the folder
  of the repository that holds your prompts, and give it the instructions
  `Use the software-factory:auditor agent to audit my sessions since the last audit.`
- **cron** (or launchd, or Task Scheduler), for example every Monday at 9:00:

  ```text
  0 9 * * 1 cd ~/src/my-repo && claude -p --agent software-factory:auditor --permission-mode auto "Audit my sessions since the last audit. Earlier reports are in ~/.factory/audits.log." >> ~/.factory/audits.log 2>&1
  ```

  cron runs with a short `PATH`: write the full path that `which claude` prints.

Nobody answers permission prompts in a scheduled run, and a prompt nobody answers is a refusal.
Allow what the auditor needs there (reading the session logs, committing) in your settings. The
kit's settings ask before `git push` and `gh pr create`, and `auto` mode still asks there. So a
scheduled run writes its report and commits each proposal to a local branch, and stops there. A
person, or the next interactive session, pushes those branches and opens the pull requests. Run the
auditor interactively and it opens them itself.

Each report and proposal states the period it covered, and the next run starts where the last one
ended. Keep the reports where the next run can read them, like the log above.

## What goes where

```text
.claude-plugin/            the plugin and its marketplace
agents/                    role prompts
skills/                    procedures
permissions/               what to set in each service, for a person to apply
.claude/settings.example.json
                           Claude Code permissions, sandbox and the plugin for a team
AGENTS.md                  where to look: which rules live where (template)
docs/agents/*.md           repository rules by topic (templates)
docs/specs/*.md            a behaviour spec, linked from the code (example)
examples/                  code that links its spec (example)
```

## Specs linked from code

A spec sits next to the code, and the code links to it with a path from the repository root.
Simplified from [examples/reschedule.ts](examples/reschedule.ts):

```ts
/**
 * Moves a booking to another slot.
 * Rules and edge cases: {@link docs/specs/example-reschedule.md}
 */
export async function rescheduleBooking(store, bookingId, slotId, now) { … }
```

See [docs/specs/example-reschedule.md](docs/specs/example-reschedule.md) and
[examples/reschedule.ts](examples/reschedule.ts). An agent that opens the function reads the spec
before changing the code; the reviewer checks that every scenario of the spec has a test.

## Other harnesses

The roles and skills are Markdown with a small front matter; only the location changes.

- **Codex**: reads `AGENTS.md` at the repository root. Keep the routing there and reference the
  role prompts from it, or load them the way your Codex version loads custom prompts.
- **Cursor**: reads `AGENTS.md` too, and project rules from `.cursor/rules/`. A role or a skill can
  become a rule file there.
- **Anything else**: give the agent `AGENTS.md`, the role prompt of the agent you start, and the
  skill for the step it runs.

Whatever the harness, check which tools each role gets: an agent without a tool list usually gets
every tool of the main session, so take away what the role must not have.

## License

[MIT](LICENSE).
