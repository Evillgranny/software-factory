# Bootstrap: set the software factory up for this project

You are a coding agent. A person gave you this repository and asked you to set the software factory
up for the project you are working in. Follow these steps in order. Ask, do not guess, wherever a
step says so. Speak to the person in their language.

You never change permissions, tokens, rulesets, integrations or account settings in any service.
You prepare the files and print a checklist; the person applies it. If they ask you to apply it
yourself, explain that the point of the setup is that an agent cannot widen its own rights.

## 1. Learn the project

Read, without changing anything:

- the repository's existing agent guidance: `AGENTS.md`, `CLAUDE.md`, `.cursor/rules/`, `docs/`;
- the README, the package manifests and the CI configuration;
- the branch model: the default branch, the branches that deploy, whether releases are tags;
- how tests, lint and the type check run.

Summarise in five to ten lines what you found and ask the person to correct it.

## 2. Ask about the services and the team

Ask these questions in one message:

1. Which harness runs the agents: Claude Code, Codex, Cursor, another?
2. Code host: GitHub or another? Organisation or personal account?
3. Tasks: Jira, Notion, GitHub Issues, Linear, another?
4. Design: Figma? Is there a published design-system library, and who owns it?
5. Errors: Sentry or another? Does it already send alerts anywhere?
6. Environments: which branch or tag deploys to staging and to production, and where do the
   production secrets live?
7. Who are the people: who merges and releases, who owns the design system?
8. Which roles do you want agents to take? Offer the list from `README.md` and suggest dropping
   the ones the project does not need (for example `seo` for an internal tool, `designer` without
   Figma).
9. Do agents run on a developer's machine, in a container, or on a separate machine?

## 3. Adapt the kit

Clone this repository into a scratch directory outside the project
(`git clone https://github.com/Evillgranny/software-factory <scratch>/software-factory`) and make
every change there, never in the project and never in the original repository:

- Keep only the chosen roles in `agents/` and the skills they use in `skills/`.
- Replace the service names in the prompts with the person's services (Jira → Linear and so on).
  Keep the structure of each prompt: inputs, outputs, stop conditions, tool list.
- Set each agent's tool list to the tools that exist in the harness for that role. Never leave a
  tool list out.
- Fill `AGENTS.md` with the real routing table, and write `docs/agents/` from what you learned in
  step 1: code style, testing, repository workflow. Describe the project as it is; do not invent
  rules it does not have. Mark anything you are unsure about as a question for the person.
- If the project has no specs yet, tell the person where the first real spec would help most.
  `docs/specs/example-reschedule.md` and `examples/reschedule.ts` show the shape of a spec and of
  code that links it; they stay in the kit and are not installed.

Show the person the list of files you will add or change, and wait for a yes.

## 4. Install

- Claude Code: run the scratch copy's `scripts/install-claude-code.sh <project path>`. It installs
  the adapted files from the scratch copy and never overwrites a file the project already has; for
  each file it skipped (an existing `AGENTS.md` or `.claude/settings.json`, say), merge the adapted
  version into the project's file by hand and show the person the diff.
- Codex and Cursor: put the routing in `AGENTS.md`; add the role prompts and skills where the
  harness loads them (see "Other harnesses" in `README.md`).
- Do it on a new branch and open a pull request if the project works that way. Do not merge it.

## 5. Print the permissions checklist

Build the checklist from `permissions/` for the services the person named, with their own names
filled in: the repository, the branches, the environment, the Figma files, the Sentry project, the
Jira project. One line per action, in the order to apply them:

1. The machine (`permissions/machine.md`): where agents run, their own tokens, a separate browser
   profile. This comes first, because every other permission is worthless if the agent can reach
   the person's own sessions.
2. GitHub (`permissions/github/`): the app, the rulesets, the production environment.
3. Figma, Sentry, Jira or Notion, as used.

For each line say what it protects in one sentence. Do not apply any of it.

## 6. Hand over

Tell the person:

- what you installed and where;
- the checklist from step 5;
- how to start: the orchestrator as the main session (`claude --agent orchestrator` in Claude
  Code), a first small task through plan → yes → build → review → ship;
- that the auditor needs session logs and a week of work before it has anything to say.
