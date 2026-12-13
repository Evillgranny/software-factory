# Jira

The project manager writes tasks and the architect comments on them; no agent deletes them.

1. Create a separate Atlassian account for the agents and add it to the Jira project.
2. Create an API token with scopes for that account: choose Jira, the scopes, and a lifetime
   between 1 and 365 days ([Atlassian](https://support.atlassian.com/atlassian-account/docs/manage-api-tokens-for-your-atlassian-account/)).
   Use read scopes for agents that only read, and `write:jira-work` for the project manager and
   the architect.
3. `write:jira-work` also covers deleting issues ([Jira scopes](https://developer.atlassian.com/cloud/jira/platform/scopes-for-oauth-2-3LO-and-forge-apps/)),
   so close deletion where Jira checks it for certain: Project settings → Permissions → the
   permission scheme → **Delete Issues** and **Delete All Comments**: do not grant them to the
   agent's account or to a group or role it is in.
4. Do not make the agent's account a project administrator.
5. Set a reminder to rotate the token before it expires.

For a plain GitHub Issues tracker, the agent's GitHub App needs Issues read and write; issue
deletion there requires admin rights, which the app does not have.
