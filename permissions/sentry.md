# Sentry

The backend agent reads errors and fixes them; it never changes or deletes issues. Sentry resolves
an issue itself when the fixing commit ships in a release.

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

Before connecting, check what personal data the app sends to Sentry: everything the agent reads goes
to the model. Scrub what the fix does not need with Sentry's data scrubbing settings.
