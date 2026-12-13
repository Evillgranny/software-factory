# Permissions

What to set in each service so that an agent's mistake cannot break anything. A person applies
these; agents never change their own permissions.

Apply in this order:

1. [The machine](machine.md): where agents run, their own tokens, a separate browser profile.
2. GitHub: [the app and rulesets](github/app-permissions.md), [the production environment](github/environment-production.md).
   Another code host needs the same: an account of the agents' own, protected branches and tags,
   production secrets out of reach.
3. As you use them: [Figma](figma.md), the [error tracker](error-tracker.md) (Sentry, GlitchTip),
   [Jira](jira.md) or [Notion](notion.md).

| Service | The agent can | The agent cannot |
| --- | --- | --- |
| GitHub | Push its own branches, open pull requests, read CI | Push to `main`, create tags, change workflows, read production secrets |
| Figma | View the product design files, insert library components, edit working files | Change the design system or the main mockups |
| Error tracker | Read issues and events | Change, resolve or delete issues |
| Jira | Create and edit tasks | Delete issues |
| Notion | Read, comment (the project manager also writes) | See pages it is not connected to |
| Machine | Use its own tokens in a container | Use a person's CLIs, keys or browser sessions |
