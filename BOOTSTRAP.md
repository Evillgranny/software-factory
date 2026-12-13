# Bootstrap: set the software factory up for this project

You are a coding agent. A person gave you this repository and asked you to set the software factory
up for the project you are working in. Follow these steps in order. Ask, do not guess, wherever a
step says so. Speak to the person in their language.

You never change permissions, tokens, rulesets, integrations or account settings in any service.
You prepare the files and print a checklist; the person applies it. If they ask you to apply it
yourself, explain that the point of the setup is that an agent cannot widen its own rights.

## 1. Learn the project

Without changing anything, find out: the guidance the repository already gives agents, what the
project is and how it is built, the branch model (the default branch, the branches that deploy,
whether releases are tags), and how the tests, lint and the type check run.

Summarise in five to ten lines what you found and ask the person to correct it.

## 2. Ask about the services and the team

Ask these questions in one message:

1. Which harness runs the agents: Claude Code, Codex, Cursor, another?
2. Code host: GitHub, GitLab, another? An organisation or a personal account?
3. Task tracker: Jira, Linear, GitHub Issues, Notion, another?
4. Design tool: Figma, Penpot, another? Is there a published design-system library, and who owns it?
5. Error tracker: Sentry, GlitchTip, another? Does it already send alerts anywhere?
6. Environments: which branch or tag deploys to staging and to production, and where do the
   production secrets live?
7. Who are the people: who merges and releases, who owns the design system?
8. Which roles do you want agents to take? Offer the roles from `README.md` and say which ones the
   project may not need (`designer` without a design tool, `copywriter` for an internal tool).
9. Do agents run on a developer's machine, in a container, or on a separate machine?

## 3. Install the roles and skills

- **Claude Code**: the factory is a plugin. Give the person the two install commands from
  `README.md`, or run them yourself if they say so. Roles the project does not need stay installed
  and idle; nothing has to be removed.
- **Codex, Cursor and others**: copy the role prompts and skills of the chosen roles to where the
  harness loads them (see "Other harnesses" in `README.md`), and replace the generic service names
  with the person's services.

## 4. Write the repository's guidance

From what you learned in steps 1 and 2, prepare:

- `AGENTS.md` with the real routing table, and the focused rule documents it routes to: code style,
  testing, repository workflow. This kit's `AGENTS.md` and `docs/agents/` show the shape. Describe
  the project as it is; do not invent rules it does not have, and mark anything you are unsure
  about as a question for the person.
- For Claude Code, the project's `.claude/settings.json` from this kit's
  `.claude/settings.example.json`, narrowed to the project's own commands. Merge it into an existing
  file rather than replacing it.
- If the project has no specs yet, tell the person where the first real spec would help most. The
  kit's example spec and the code that links it show the shape; they are not installed.

Show the person the list of files you will add or change, and wait for a yes. Make the change on a
new branch and open a pull request if the project works that way. A person merges it.

## 5. Print the permissions checklist

Build the checklist from `permissions/` for the services the person named, with their own names
filled in: the repository, the branches, the environment, the design files, the error-tracker
project, the tracker project. One line per action, in the order to apply them:

1. The machine (`permissions/machine.md`): where agents run, their own tokens, a separate browser
   profile. This comes first, because every other permission is worthless if the agent can reach
   the person's own sessions.
2. The code host (`permissions/github/` for GitHub; the same rules for another host): the agents'
   app or account, the protected branches and tags, the production environment.
3. The task tracker, the design tool and the error tracker, as used.

For each line say what it protects in one sentence. Do not apply any of it.

## 6. Hand over

Tell the person:

- what you installed and where;
- the checklist from step 5;
- how to start: the architect as the main session (`claude --agent software-factory:architect` in
  Claude Code), and a first small task through plan → yes → build → review → ship;
- that the auditor runs on a schedule they choose and needs some sessions of real work before it
  has anything to say.
