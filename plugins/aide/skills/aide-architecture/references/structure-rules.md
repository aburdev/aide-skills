# Structure rules

Use these rules to choose the code structure, the interfaces and the data model.
These choices tell the AI agents that write the code where each piece of code goes.
They set boundaries and the general approach. They do not design each class or each endpoint.

## Level of detail

Write only what an agent needs to put new code in the right place.

1. Write: modules, layers, dependency direction, folder names on the top 3 levels, naming patterns.
2. Write: API groups and their main operations, events, external systems.
3. Write: entities, owner modules, relations, and the key fields.
   Key fields are IDs, foreign keys and fields that a business rule depends on (for example a unique name or a status).
4. Do not write: class names, method signatures, request or response bodies, full column lists.
   They come later, with the work on each ticket.
5. If you are not sure of a detail now, leave it out. A missing detail is better than a wrong one.

## Follow the stack

The structure must follow the normal practice of the chosen language and framework.
Do not copy a structure from another stack. A good Python structure is not a good .NET structure.

1. Use the folder and project layout that the framework expects.
2. Use the patterns that the community of the stack uses for this size of system.
3. Use the naming rules of the language (for example `snake_case` in Python, `PascalCase` for C# types).
4. If the system has code, describe its current structure. Change it only if the user wants that.
   If the code breaks the rules you choose, list the main places under "Check these" in `architecture.md`.

Hints for common stacks. For other stacks, use the same ideas with the normal tools of that stack.

1. .NET: one project per layer (for example Domain, Application, Infrastructure, Api).
   Project references set the direction. NetArchTest checks the rest in a test.
2. Java or Kotlin: one Gradle or Maven module per layer or per business module. ArchUnit checks the rules in a test.
3. Python: one package per business module, layers as sub-packages.
   The domain does not import the framework or the database library. import-linter checks the rules.
4. TypeScript on the server: one folder per business module, with one `index.ts` as its public interface.
   dependency-cruiser or eslint-plugin-boundaries checks the rules.
5. Go: one package per business module. Put private code in `internal/`. The compiler stops import cycles.
6. Frontend (React, Angular, Vue and similar): feature folders, a shared folder for UI parts, one API client layer.
   Components do not call the server directly. They use the API client.

## Choose the style

Choose the simplest style that fits the drivers.

1. Prototype or small system with few business rules: layered or feature folders, with 2 or 3 layers.
2. Real system with many business rules: clean architecture (also called hexagonal or ports and adapters).
   The domain has the rules and does not know the database, the framework or the API.
3. Many features that change on their own: vertical slices inside a modular monolith.
   Each slice has its own code for one use case. Slices share only the domain and common code.
4. Group the code by business modules first, then by layers inside each module.
   A module is a business area of the spec (for example "Projects" or "Time entries"). It owns its data.
5. In expert mode, the style is an important decision. Give options and let the user decide.

## Boundaries

Each structure has these rules. Write them in `code-structure.md`, adapted to the stack.

1. The direction of dependencies between layers. Inner layers never import outer layers.
2. No import cycles between modules or layers.
3. A module uses another module only through its public interface or through events.
4. A module never reads or writes the tables of another module.
5. Each layer has a list of what it must not do. For example: "Controllers have no business rules."

## Checks

A rule that no tool checks will break. Choose how each boundary is checked.

1. Use the strongest check the stack has: the compiler first, then a test, then a linter.
2. Name the tool and the rules it checks. The checks run in CI.
3. Prototype: the checks are optional. If you skip them, list them under "Later" in `architecture.md`.

## Reference slice

AI agents copy patterns from code more than from text. Plan one example for them to copy.

1. Choose the first ticket to build. It must go through all layers: API, use case, domain, database.
2. Choose a ticket with simple business rules, so the pattern is clear.
3. If the feature has no tickets yet, name the feature.
4. Later work copies the pattern of this slice.

## Interfaces

1. Choose one API style for the whole system (for example REST, GraphQL or gRPC), unless a driver needs more.
2. Choose where the exact contract lives (for example an OpenAPI file made from the code). Do not write it yourself.
3. Choose one error format, one rule for paging and one rule for versions. All endpoints follow them.
4. Group endpoints by module. Each group belongs to one module.
5. Use events only if a driver needs them (for example slow work, or another system that must know about a change).
6. Each "Other system" of the spec has one row: direction, protocol and the module that owns the connection.

## Data model

Write `data-model.md` only if the system has a database.

1. Use the business objects of the spec as the entities. Use the same names.
2. Give each entity one owner module.
3. Show the relations in a mermaid `erDiagram`. Show only entities and relations, no fields.
4. Choose the general rules: type of ID, time zone of timestamps, soft or hard delete, the migration tool.
5. Each change to the schema is a migration. Nobody changes the database by hand.

## Conventions

Choose one pattern for each topic. All code follows the same pattern.

1. Errors: how errors go from the domain to the API, and the format the user sees.
2. Validation: which layer checks the input, and which layer checks the business rules.
3. Security: where the system checks the login and the role of the user.
4. Transactions: which layer starts and ends them.
5. Logging: what to log, what never to log (for example passwords or private data).
6. Config and secrets: where they are stored. Secrets never go in the code.
7. Tests: which test type covers which layer, and what the tests may replace with a fake.
8. Libraries: the list of allowed libraries. A new library needs the user's OK.
