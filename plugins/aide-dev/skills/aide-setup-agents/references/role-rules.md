# Role rules

A role is a kind of engineer work in this project: for example backend, frontend or iOS.
The engineer agent works in one role at a time. The role map tells it which role a change needs.

## One role for each app

1. An app is a part of the system with its own code and stack: for example a web frontend, an API, a worker, an iOS app.
   Find the apps in "Tech stack" and "System parts" of `architecture.md`, and in the app headings of `code-structure.md`.
2. Make one role for each app. Do not make a role for a database, a hosting service or an external system.
   Their code (migrations, scripts) belongs to the role of the app that owns it.
3. Name the role by its kind, in lower case: `backend`, `frontend`, `ios`, `android`, `mobile`, `desktop`, `worker`.
   If two apps have the same kind, add the app name: `backend-api`, `backend-billing`.
4. A system with one app has one role. Example: an iOS app in Swift has only the role `ios`.
5. Infrastructure code (for example Terraform) gets a role only if the user asks for it.

## What each role has

1. App and stack: the app name and the main language and framework, for example "api: .NET 9, ASP.NET Core".
2. Works as: one line on the kind of engineer and the focus.
   Example: "backend engineer: business rules, API, data access."
3. Folders: the folders of the app code and of its tests, from the folder layout in `code-structure.md`.
   If the code does not exist yet, use the folders of the architecture. Mark them "(not created yet)".
4. Uses the design: "yes" for a role with a user interface. Else "no".
5. References: the files to read before the work. Use only files that exist.
   - Each role: the app section of `code-structure.md`.
   - A role with an API or events: `interfaces.md`. A role that stores data: `data-model.md`.
   - A role with a user interface: `interfaces.md` (the API it calls), `aide-docs/design/design-system.md`, `aide-docs/design/foundations.md`,
     `aide-docs/design/components.md`, `aide-docs/design/patterns.md`, and `aide-docs/design/ui/screens/<feature folder>/` for the screens of the feature.
6. Commands: build, checks (lint, format, types), unit tests, integration tests and e2e tests.
   Take them from `conventions.md` and from the build files of the code (package files, project files, scripts).
   If you guess a command, mark it "(guess)". If there is no command yet, write "-".
7. Tests: the kinds of tests the role writes, from the "Tests" part of `conventions.md`.

## Shared part

1. Always read: `aide-docs/architecture/architecture.md`, `aide-docs/architecture/code-structure.md` and `aide-docs/architecture/conventions.md`.
2. Shared folders: folders that more than one role may change, for example a shared contract or a shared package.
   Use only folders that the architecture or the code has. If there are none, delete the line.
3. E2e tests: one owner role, its folder and its command.
   The owner is the role of the main user interface. If there is no user interface, the owner is the main backend role.
   If there are two or more user interfaces, ask the user which one owns the e2e tests.
4. Order: the order in which the engineer builds the roles when one ticket needs more than one.
   The role that gives a contract to the others comes first: the backend before the frontend and the mobile apps.

## How the engineer picks a role

Write these rules in the role map as they are:

1. A change belongs to the role whose folders hold the file.
2. A change to a screen, a component, a style or a text on the screen belongs to the role of that user interface.
3. A change to a business rule, an API, an event or the stored data belongs to the role of the app that owns it.
4. A ticket that needs two roles is built one role at a time, in the order of the role map.

## Skills of the team

1. Link a skill to the role whose stack it is about.
   Example: `react-rules` to `frontend` (React), `dotnet-rules` to `backend` (.NET), `swift-rules` to `ios`.
2. A skill about a language or framework that more than one role uses goes to each of them.
3. Link a skill to agents:
   - engineer: each skill of the role.
   - reviewer: each skill with rules, conventions or a checklist for the code.
   - qa: each skill about tests (for example `playwright-rules`, `xunit-rules`).
4. Write the agents after the skill name, for example "`react-rules` (engineer, reviewer)".
5. A skill that fits no role, or that is not about code, goes to "Not used". The user can move it.
