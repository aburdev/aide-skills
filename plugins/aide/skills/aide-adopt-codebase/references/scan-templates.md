# Scan templates

Three scan files. Each one is the input of one aide skill. Each one holds only its own part.

## Size limits

1. Functional scan: max 80 lines. Technical scan: max 120 lines. UI scan: max 100 lines.
2. Each section: max 12 bullets or table rows. A large system joins small items.
3. Delete a section if it has nothing to say. "Not sure" is always present.
4. If there is nothing under "Not sure", write "Nothing. All facts come from the code."

## Functional scan: `aide-docs/specs/codebase-scan.md`

For `/aide-create-spec`. A non-technical person must understand it.
No paths, no names of code, no technical words.

````markdown
# <System name>: codebase scan (functional)

Date: <today's date>
Source: code at commit <short commit ID, or "-">. Docs: <docs that you read, or "none">.

<Max 3 sentences: what the system does and for whom, in business words.>

## Not sure

- <Guess or unclear point. Say why it matters in a few words.>

## Users and roles

- <Role>: <what this role can do, in one line.>

## Features found

| Feature | What the user can do | State |
|---------|----------------------|-------|
| <Verb + object> | <one line> | <working, partial or looks unused> |

## Business rules found

- <Rule, with the number if there is one.> (<feature>)

## Business objects

- <Object>: <what it is, in one line.>

## Other systems

- <System>: <what information goes in or out.>

## Gaps

- <Half-built feature, or a rule that the code checks in one place but not in another.>

## Plans of the user

- <What the user plans next, from step 1.>
````

## Technical scan: `aide-docs/architecture/codebase-scan.md`

For `/aide-architecture`. Technical words and paths are fine.

````markdown
# <System name>: codebase scan (technical)

Date: <today's date>
Source: code at commit <short commit ID, or "-">. Docs: <docs that you read, or "none">.

## Not sure

- <Guess or unclear point.>

## Stack

| Area | Found | Where |
|------|-------|-------|
| <language, framework, database, login, hosting, ...> | <name and version> | `<file>` |

## Apps and parts

- <App or part>: <its job, in one line>. `<folder>`

## Code structure

- Style: <the structure style that most of the code uses, for example feature folders or layers>
- Modules: <main modules>
- Layers: <layers and their folders>
- Reference module: <the module that follows the patterns best>

## Interfaces

- <API style, API groups, events, clients of other systems.>

## Data storage

- <Database, main entities, migration tool.>

## Tests

| Kind | Folder | Command | Note |
|------|--------|---------|------|
| <unit, integration or e2e> | `<folder>` | `<command>` | <which parts have no tests> |

## Build and deploy

- <CI tool, environments, hosting, from the files.>

## Settings

- <Names of the settings and secrets. Never the values.>

## Feature map

| Feature | Folders |
|---------|---------|
| <feature name from the functional scan> | `<folder>`, `<folder>` |

## Problems found

- <Problem>: `<folder or file>`
````

## UI scan: `aide-docs/design/codebase-scan.md`

For `/aide-create-design-system`. Only if the product has a UI. Paths are fine. Do not name frameworks.

````markdown
# <Product name>: codebase scan (UI)

Date: <today's date>
Source: code at commit <short commit ID, or "-">.

## Not sure

- <Guess or unclear point.>

## Platforms

- <web, iOS, Android, desktop>: <input: touch, mouse, keyboard>

## Where the UI is

- Theme and style files: `<paths>`
- Shared components: `<folder>`
- Screens: `<folder>`

## Values found

| Kind | Main values | Number of different values |
|------|-------------|----------------------------|
| Colors | <the values that most of the code uses> | <number> |
| Fonts | <families and weights> | <number> |
| Font sizes | <values> | <number> |
| Spacing | <values> | <number> |
| Corner radius | <values> | <number> |
| Shadows | <values> | <number> |
| Motion | <durations> | <number> |

## Components found

- <Component>: <variants>, <states that the code has>. `<folder or file>`

## Screens found

- <Screen>: <feature name from the functional scan>

## Problems found

- <Problem>: `<folder or file>`
````
