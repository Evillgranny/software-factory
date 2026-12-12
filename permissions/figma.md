# Figma

The designer agent builds screens from the design system but must not change the design system:
an edited button would change in every mockup of the product.

The agent works through a Figma MCP server under an account, and Figma checks that account's
rights. Docs: [publishing and using libraries](https://help.figma.com/hc/en-us/articles/360025508373).

1. Create a separate Figma account for the agent (a seat for an editor, since it edits working
   files).
2. Design-system file: share it with the agent's account as **can view**. That is enough to insert
   components from the published library.
3. Create a project for working files, for example "Agent drafts", and give the agent's account
   **can edit** on that project only.
4. Do not add the agent to other projects or to the team with edit rights.
5. Sign the Figma MCP server in as the agent's account, never as a person.

The designer, a person, reviews the agent's frames in the working-files project and moves what is
accepted into the main mockups.
