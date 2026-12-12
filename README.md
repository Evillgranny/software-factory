# Software factory

Agents, skills and permissions for a software factory: a set of agents that takes a task and
carries it to a pull request while a person makes the decisions. This is the kit described in the
article [You're right, I shouldn't have deleted your database](https://sugarmosh.com/blog/ai-agent-permissions)
([in Russian](https://sugarmosh.com/ru/blog/ai-agent-permissions)).

The files work out of the box in Claude Code. The prompts are plain Markdown, so the same roles and
procedures fit any harness (see [Other harnesses](#other-harnesses)).

Русская версия: [README.ru.md](README.ru.md).

## Give it to your agent

The fastest way in: open your project with your coding agent and tell it

> Read https://github.com/Evillgranny/software-factory, starting with BOOTSTRAP.md, and set the
> software factory up for this project.

[BOOTSTRAP.md](BOOTSTRAP.md) makes the agent ask which services you use, adapt the roles and rules
to your repository, install the files, and print a checklist of the permissions for you to apply.
The agent never changes permissions in your services itself: that is the part a person owns.

## Three layers

The factory has three layers that change at different speeds.

| Layer | What it is | Who changes it | How often |
| --- | --- | --- | --- |
| Permissions | What each agent can reach in GitHub, Figma, Sentry, Jira or Notion, and on the machine | A person, in the services | Rarely |
| Prompts, skills, tools | How each agent does its work | The auditor agent, through pull requests a person merges | Often |
| Tests and specs | What the product must do | People and agents, checked by CI | With the product |

Safety rests on the first layer. A rule in a prompt is a request; a permission in a service is a
check that holds whatever the model decides. So the prompts here describe the work, and the
dangerous actions are closed in [permissions/](permissions/).

## Roles

| Agent | Does | Reads | Writes | Model tier |
| --- | --- | --- | --- | --- |
| [orchestrator](agents/orchestrator.md) | Plans, hands out work, accepts results; the main session | Everything, through scouts | Plans | Strong |
| [analyst](agents/analyst.md) | Scenarios and acceptance criteria from what the code already has | Code, tasks | Tasks, specs (draft) | Strong |
| [pm](agents/pm.md) | Builds tasks, links them, unblocks them | Tasks, Figma, code | Tasks | Mid |
| [designer](agents/designer.md) | Screens from the design system | Tasks, the design library | Figma working files | Strong |
| [scout](agents/scout.md) | Finds code and facts, returns `path:line` | Code, code index, logs | Nothing | Cheap |
| [backend](agents/backend.md) | Server code and tests to an approved plan | Repository, Sentry | Its own branch | Strong |
| [frontend](agents/frontend.md) | UI code and tests to an approved plan | Repository, Figma | Its own branch | Strong |
| [reviewer](agents/reviewer.md) | Reviews a diff with a fresh context | Repository | Nothing | Strong |
| [qa](agents/qa.md) | Checks the feature on staging, spec coverage | Staging, tests, specs | Reports | Mid |
| [seo](agents/seo.md) | Metadata and markup of public pages | Repository, staging | Reports | Mid |
| [worker](agents/worker.md) | Mechanical jobs: translations, bulk edits | The named files | The named files | Mid |
| [ci-fixer](agents/ci-fixer.md) | Triages failing CI, fixes mechanical breakage | CI logs, repository | Its own branch | Mid |
| [auditor](agents/auditor.md) | Reads a sample of session logs, proposes changes | Session logs, the installed prompts | Pull requests to the prompts | Strong |

Model tiers map to whatever your harness offers. In the Claude Code files: strong is `opus`, mid
is `sonnet`, cheap is `haiku`.

## Skills

| Skill | When |
| --- | --- |
| [plan](skills/plan/SKILL.md) | A task arrives; write a plan and wait for a person's yes |
| [build](skills/build/SKILL.md) | The plan is approved; an engineer implements it |
| [review](skills/review/SKILL.md) | The engineer reports done; fresh reviewers check the diff |
| [ship](skills/ship/SKILL.md) | The review approves; push and open the pull request |
| [ci-fix](skills/ci-fix/SKILL.md) | CI fails on a pull request |
| [task-chain](skills/task-chain/SKILL.md) | A feature goes analyst → designer → project manager before code |
| [triage-sentry](skills/triage-sentry/SKILL.md) | A Sentry alert arrives; reproduce, fix, open a pull request |
| [audit-sessions](skills/audit-sessions/SKILL.md) | Weekly: learn from a sample of session logs |

The cycle for a task: plan → a person's yes → build → review → ship. Only a person merges, each pull
request separately.

## What goes where

```text
AGENTS.md                  where to look: which rules live where (template)
docs/agents/*.md           repository rules by topic (examples)
docs/specs/*.md            behaviour specs, linked from the code (example, stays in the kit)
examples/                  code that links its spec (stays in the kit)
agents/                    role prompts
skills/                    procedures
permissions/               what to set in each service, for a person to apply
                           (installed as docs/permissions/)
.claude/settings.example.json
                           Claude Code permissions and sandbox
scripts/install-claude-code.sh
                           copies the kit into a project
```

## Install in Claude Code by hand

```sh
git clone https://github.com/Evillgranny/software-factory
software-factory/scripts/install-claude-code.sh /path/to/your/project
```

The script copies `agents/` to `.claude/agents/`, `skills/` to `.claude/skills/`, `permissions/`
to `docs/permissions/`, and the `AGENTS.md`, `docs/agents/` and settings templates into the project
where those files do not exist yet. It never overwrites a file. The example spec and code stay in
the kit. Then:

1. Edit `AGENTS.md` and `docs/agents/` to describe your repository.
2. Review `.claude/settings.json` (copied from the example) and narrow the allowed commands.
3. Apply `docs/permissions/` (this kit's [permissions/](permissions/)) in your services; start
   with [the machine](permissions/machine.md) and [GitHub](permissions/github/app-permissions.md).
4. Match the MCP tool names in each agent's `tools` line (`mcp__figma__*`, `mcp__jira__*`,
   `mcp__sentry__*`, `mcp__playwright__*`, `mcp__codegraph__*`) to the names of the MCP servers you
   configured, and remove the ones you do not use.
5. Start the main session as the orchestrator: `claude --agent orchestrator`.

Plans live outside the repository, in `~/.factory/plans/<repository>/` by default; set
`FACTORY_PLANS` to change it, and change `permissions.additionalDirectories` in
`.claude/settings.json` with it, so that the orchestrator may write there.

## Specs linked from code

A spec sits next to the code in `docs/specs/`, and the code links to it with a path from the
repository root. Simplified from [examples/reschedule.ts](examples/reschedule.ts):

```ts
/**
 * Moves a booking to another slot.
 * Rules and edge cases: {@link docs/specs/example-reschedule.md}
 */
export async function rescheduleBooking(store, bookingId, slotId, now) { … }
```

See [docs/specs/example-reschedule.md](docs/specs/example-reschedule.md) and
[examples/reschedule.ts](examples/reschedule.ts). An agent that opens the function reads the spec
before changing the code; QA checks that every scenario of the spec has a test.

## Other harnesses

The roles and skills are Markdown with a small front matter; only the location changes.

- **Codex**: reads `AGENTS.md` at the repository root. Keep the routing there and reference the
  role prompts from it, or load them the way your Codex version loads custom prompts.
- **Cursor**: reads `AGENTS.md` too, and project rules from `.cursor/rules/`. A role or a skill can
  become a rule file there.
- **Anything else**: give the agent `AGENTS.md`, the role prompt of the agent you start, and the
  skill for the step it runs.

Whatever the harness, write each agent's tool list out: an agent without one usually gets every
tool of the main session.

## License

[MIT](LICENSE).
