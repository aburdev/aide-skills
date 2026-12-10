# Roles (aide)

Written by /aide-setup-agents on <date>. Source: `aide-docs/architecture/architecture.md` (<status line of the file>).
Run /aide-setup-agents again after a change of the architecture or the skills. Do not change this file by hand.

The engineer works in one role at a time. This file says what each role does, where its code is, and what to read and use.

## How to pick a role

1. A change belongs to the role whose folders hold the file.
2. A change to a screen, a component, a style or a text on the screen belongs to the role of that user interface.
3. A change to a business rule, an API, an event or the stored data belongs to the role of the app that owns it.
4. A ticket that needs two roles is built one role at a time, in the order below.

## Shared

- Order: <role 1>, <role 2>
- Always read: `aide-docs/architecture/architecture.md`, `aide-docs/architecture/code-structure.md`, `aide-docs/architecture/conventions.md`
- Shared folders: `<folder>` (<what it holds>)
- E2e tests: owner `<role>`, folder `<folder>`, command `<command>`

## Role: <role name>

- App: <app name>: <language, framework>
- Works as: <kind of engineer>: <focus>
- Folders: `<code folder>`, `<test folder>`
- Uses the design: <yes or no>
- References: `<file>`, `<file>`
- Skills: `<skill>` (<engineer, reviewer, qa>)
- Build: `<command>`
- Checks: `<command>`
- Unit tests: `<command>`
- Integration tests: `<command>`

## Not used

- `<skill>`: <why it fits no role>
