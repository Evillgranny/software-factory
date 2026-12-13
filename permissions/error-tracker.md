# Error tracker

The backend agent reads errors and fixes them; no agent changes or deletes an issue. The token you
give the agents reads and nothing more, whatever the tracker.

## Sentry

Sentry resolves an issue itself when the fixing commit ships in a release.

1. Settings → Developer Settings → Custom Integrations → **Create New Integration** → Internal
   Integration ([docs](https://docs.sentry.io/organization/integrations/integration-platform/internal-integration/)).
2. Permissions: Issue & Event **Read** (`event:read`), Project **Read** (`project:read`),
   Organization **Read** (`org:read`). Nothing else: `event:write` already allows changing issues,
   `event:admin` deleting them ([scopes](https://docs.sentry.io/api/permissions/)).
3. Webhook URL: the endpoint of the service that starts the agents. Enable the **Alert Rule
   Action** so alert rules can send to this integration
   ([issue alert webhooks](https://docs.sentry.io/organization/integrations/integration-platform/webhooks/issue-alerts/)).
4. In the project's alert rules, add the action "Send a notification via <your integration>" to
   the rules that should start a fix.
5. Use the integration's token for the agent. It belongs to the organisation, not to a person, and
   can be revoked at any time.
6. Connect the repository and set up releases with commits, so `Fixes <ISSUE-ID>` in a merged pull
   request resolves the issue when it ships
   ([associate commits](https://docs.sentry.io/product/releases/associate-commits/)).

## GlitchTip

GlitchTip aims to be compatible with the Sentry API
([integrations](https://glitchtip.com/documentation/integrations)), but its tokens belong to a user,
not to an integration.

1. Create a separate GlitchTip user for the agents and add it only to the organisation and team that
   own the project.
2. As that user: Profile → Auth Tokens. Give the token read scopes only. A token reaches every project
   its user can see, which is why the user is separate.
3. If you connect GlitchTip's MCP server ([docs](https://glitchtip.com/documentation/mcp)),
   authenticate it with that read-only token, not with OAuth: OAuth signs in with all the rights of
   the user, and the server has a tool that resolves and ignores issues.
4. Projects → the project's settings → Project Alerts → **Create New Alert**, then **Add An Alert
   Recipient** with a webhook URL: the endpoint of the service that starts the agents
   ([alerts](https://glitchtip.com/documentation/error-tracking)).
5. Its documentation does not describe resolving issues from commit messages, so a person resolves
   the issue once the fix is released.

## Personal data

Before connecting, check what personal data the app sends to the tracker: everything the agent reads
goes to the model. Scrub what a fix does not need with the tracker's data scrubbing settings, or in
the SDK before the event is sent.
