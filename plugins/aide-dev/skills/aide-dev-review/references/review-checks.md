# Review checks

Do the checks in this order. The first checks find the problems that cost the most.

## 1. Scenarios

1. Each scenario of the ticket works in the code. Follow the path of each scenario through the code.
2. Each rule of the feature spec that the ticket uses is in the code, with the right limits.
3. The code does not do things that the "Out" line of the ticket excludes.
4. Technical ticket: each acceptance criterion is met, and the behavior does not change.

## 2. Security and data

1. Each action checks who the user is and what the user may do, as `aide-docs/architecture/conventions.md` says.
2. Input from outside is checked before use.
3. No secrets, keys or passwords in the code.
4. No private data in logs or error messages.

## 3. Architecture

1. Each piece of code is in the module and the layer that `aide-docs/architecture/code-structure.md` gives.
2. The dependency rules hold. No import from a layer or module that the rules do not allow.
3. The APIs and events follow `aide-docs/architecture/interfaces.md`.
4. The data follows `aide-docs/architecture/data-model.md`, if it exists. Only the owner module writes its data.
5. Errors, validation, logging and config follow `aide-docs/architecture/conventions.md`.
6. No new library that `aide-docs/architecture/conventions.md` does not allow.

## 4. Design (only for code of a UI role)

1. The UI uses only the tokens of `aide-docs/design/foundations.md`. No color, size, font or duration that is not a token.
2. The UI uses the components of `aide-docs/design/components.md`, with all their states.
3. Navigation, forms, feedback and text follow `aide-docs/design/patterns.md`.
4. The screens match the mockups in `aide-docs/design/ui/screens/<feature folder>/`, if they exist: content, states and screen sizes.

## 5. Skills of the role

1. The code follows each skill of the role that is for the reviewer.
2. Name the skill in the finding.

## 6. Tests

1. Each scenario has at least one integration or e2e test.
2. The e2e tests match the test case file: one test per case, with the case ID in the name.
3. No test was removed or made weaker to make it pass.
4. The tests check what the scenario says the role sees, not only that the code runs.

## 7. Scope

1. The change touches only what the ticket needs.
2. No change to `aide-docs/specs/`, `aide-docs/architecture/` or `aide-docs/design/`, except the test case file of the ticket.

## Severity

- blocker: a scenario does not work, a technical ticket changes the behavior, a security problem, or data can break. The ticket cannot be done.
- major: a rule of the architecture, the design or a skill is broken, or a scenario has no test.
- minor: a small problem that does not break a rule, for example a name that does not follow the naming rule.

Do not report style that a formatter or a linter fixes.
