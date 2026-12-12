# AGENTS.md

This file routes agents and people to the rules of this repository. Every rule lives in one focused
document; open only the one that concerns your task. `CLAUDE.md` is a symlink to this file.

Replace the example rows with your own documents. Keep this file short: it is read on every task.

## Where the rules live

| If you are ...                                     | Open                                 |
| -------------------------------------------------- | ------------------------------------ |
| Writing or changing code, types or styles          | `docs/agents/code-style.md`          |
| Writing or running tests                           | `docs/agents/testing.md`             |
| Creating branches, commits or pull requests        | `docs/agents/repository-workflow.md` |
| Changing behaviour a spec describes                | `docs/specs/<feature>.md`            |

## Invariants

These apply to every task.

- Work happens on a task branch and reaches the main branches only through a pull request that a
  person merges. Agents never merge.
- A comment `{@link docs/specs/...}` in the code points to the spec of that behaviour. Read the spec
  before changing the code, and stop and ask when the spec and a test disagree.
- Run heavy checks (the test suite, full lint, the type check) one command at a time.
- Plans live outside the repository, in `${FACTORY_PLANS:-~/.factory/plans}/<repository>/`.
- If two rules conflict, stop and ask. Do not pick the easier one.

## Source of truth order

1. The task.
2. This file.
3. The focused documents above.
4. Nearby code and tests.
