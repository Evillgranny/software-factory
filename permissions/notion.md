# Notion

If tasks and specs live in Notion, use an internal integration with capabilities
([docs](https://developers.notion.com/reference/capabilities)).

1. Settings → Connections → Develop or manage integrations → New integration, internal, in your
   workspace.
2. Capabilities for the agents doing the work: **Read content** and **Insert comments**.
3. A second integration for the project manager agent adds **Insert content** and **Update
   content**.
4. No user information capabilities unless an agent needs to mention people.
5. Connect each integration only to the pages it needs (the page's ⋯ menu → Add connections). An
   integration sees nothing else.
