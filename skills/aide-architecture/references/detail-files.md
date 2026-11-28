# Detail files

The detail files hold the rules that the AI agents follow when they write code.
`architecture.md` stays short for the human. It links to these files.

## Files

| File | When | Content |
|------|------|---------|
| `code-structure.md` | Always | Modules, layers, dependency rules, folders, naming, reference slice, checks |
| `interfaces.md` | Always | API style, API groups, events, external systems |
| `data-model.md` | Only if the system has a database | Entities, owner modules, relations, data rules |
| `conventions.md` | Always | Errors, validation, security, logging, config, tests, libraries |

## Rules for all detail files

1. Write each file in the folder of `architecture.md`.
2. Max 100 lines per file. Each section: max 10 bullets or table rows.
3. Keep the level of detail in `structure-rules.md`. No class names, no request or response bodies, no full column lists.
4. Use the same names in all files: the same module names, entity names and layer names.
5. Do not repeat a fact in two files. Write it in one file. If another file needs it, write the file name.
6. Write rules as orders that an agent can follow: "Put business rules in the domain layer."
7. Delete a section if it has nothing to say.
8. Do not mark each choice. The decisions and the "(chosen by AI)" marks are in `architecture.md`.
   Only the "Style" line of `code-structure.md` names its decision.
9. The files have no "Status" line. The status of `architecture.md` is the status of all files.

## Template: code-structure.md

If the system has more than one application (for example a backend and a frontend),
repeat "Layers", "Dependency rules" and "Folder layout" for each one, under a heading with its name.

````markdown
# <System name>: code structure

Style: <for example clean architecture, vertical slices, layered> (<D-ID or "chosen by AI">)

<Max 2 sentences: the main idea, so an agent can decide where new code goes.>

## Modules

| Module | Owns | Features |
|--------|------|----------|
| <business area> | <business objects> | <feature IDs> |

## Layers

| Layer | Job | Must not |
|-------|-----|----------|
| <layer> | <what goes here> | <what never goes here> |

## Dependency rules

1. <Allowed direction between layers, for example "Api -> Application -> Domain".>
2. <How modules talk to each other, for example "only through the public interface of the module".>
3. No import cycles between modules or layers.

```mermaid
flowchart TD
  <layer or module> --> <layer or module>
```

## Folder layout

```text
<top 3 levels of folders, with a short comment on each>
```

## Naming

- <Kind of code>: <pattern, for example "use case: <Verb><Noun>, one per file">.

## Reference slice

Build <ticket ID and name, or feature ID> first, through all layers. Later work copies its pattern.

## Checks

- <Tool>: <rules it checks>. Runs in <CI, tests or build>.
````

## Template: interfaces.md

````markdown
# <System name>: interfaces

## API rules

- Style: <REST, GraphQL, gRPC or other>, <format>.
- Contract: <where the exact contract lives and how it is made>.
- Errors: <one error format for all endpoints>.
- Login: <how each call proves who the user is>.
- Lists: <paging and sorting rule>.
- Versions: <rule for changes that break a client>.

## API groups

| Group | Module | Main operations | Roles |
|-------|--------|-----------------|-------|
| <for example /projects> | <module> | <for example list, get, create, archive> | <roles from the spec> |

## Events

| Event | Sent by | Used by | When |
|-------|---------|---------|------|
| <event name> | <module> | <modules or systems> | <business moment> |

## External systems

| System | Direction | Protocol | Owner module |
|--------|-----------|----------|--------------|
| <other system of the spec> | <in, out or both> | <protocol> | <module> |
````

## Template: data-model.md

````markdown
# <System name>: data model

Database: <name>. Migrations: <tool>.

## Entities

| Entity | Owner module | Key fields | Rules |
|--------|--------------|------------|-------|
| <business object> | <module> | <IDs, foreign keys, fields a rule depends on> | <for example "name is unique per team"> |

## Relations

```mermaid
erDiagram
  <ENTITY> ||--o{ <ENTITY> : <relation>
```

## Data rules

1. Only the owner module writes to its tables. Other modules use its public interface.
2. IDs: <type>.
3. Time: <time zone and type of timestamps>.
4. Delete: <soft or hard, and for which entities>.
5. Each change to the schema is a migration. Nobody changes the database by hand.
````

## Template: conventions.md

````markdown
# <System name>: conventions

## Errors

- <How errors go from the domain to the API, and what the user sees.>

## Validation

- <Which layer checks the input, and which layer checks the business rules.>

## Security

- <Where the system checks the login and the role. Which data is private and how it is protected.>

## Transactions

- <Which layer starts and ends a transaction.>

## Logging

- <What to log, with which tool. What never to log.>

## Config and secrets

- <Where config and secrets are stored. Secrets never go in the code.>

## Tests

| Test type | Covers | Tool | Fakes allowed |
|-----------|--------|------|---------------|
| <unit, integration, e2e> | <layer or part> | <tool> | <what the test may replace> |

## Libraries

| Area | Library | Note |
|------|---------|------|
| <area> | <library> | <one line> |

A library that is not in this table needs the user's OK. Add it here when the user agrees.
````
