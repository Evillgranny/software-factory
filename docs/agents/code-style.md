# Code style

Example document. Replace it with the rules of your repository; keep one rule per line and name the
tool that enforces it, so an agent knows which rules lint already checks.

## Types

- `strict` TypeScript. No `any`, no `as` casts, no non-null `!` (`@typescript-eslint` rules).
- Data from outside (requests, webhooks, third-party responses) is parsed with a schema where it
  enters the app; the rest of the code uses the inferred type.
- Generated types are imported from their generated file, never copied by hand.

## Structure

- A component takes props and renders; data fetching and business logic live in the feature that
  uses it.
- A new helper, hook or component has a reason: search for an existing one first.
- A function that implements a spec links it with a path from the repository root:
  `{@link docs/specs/<feature>.md}`.

## Errors

- No error is swallowed. Throw, or let the caller that can decide handle it.
- A `catch` handles the failure it expects and rethrows everything else.

## Text

- User-visible text goes through the i18n layer, in every supported locale in the same change.

## Formatting

- The formatter owns formatting. Run it before committing.
