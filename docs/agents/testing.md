# Testing

Example document. Replace the commands and tiers with your own.

## Tiers

| Tier        | Files             | Command                                |
| ----------- | ----------------- | -------------------------------------- |
| unit        | `src/**/*.test.ts` | `npm run test:unit -- <file>`         |
| integration | `src/**/*.int.test.ts` | `npm run test:integration -- <file>` |
| e2e         | `e2e/*.spec.ts`   | `npm run test:e2e -- <file>`           |

Run one file at a time locally. CI runs everything.

## When to write a test

- Every scenario in `docs/specs/` has a test, and the test names the scenario. The reviewer
  checks this before accepting a feature.
- A bug fix gets a test that fails without the fix. Show both runs in the report.
- Before adding a test, state the rule it protects and the wrong result a regression would cause.

## How tests look

- `test('should <expected> when <condition>')`.
- Arrange, act, assert, separated by blank lines.
- Expected values are literals, not computed by the code under test.
- No `.only`, no `.skip`, no sleeps or retries.
- Outside services are faked; no test reaches a real third-party API.

## Specs and tests disagree

When a spec and a test say different things, the agent stops and asks a person. It does not
change either to make the other pass.
