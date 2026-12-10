# Architecture template

## Size limits

1. Guided mode: max 60 lines. Expert mode: max 120 lines. Blank lines do not count.
2. Each section: max 8 bullets or table rows.
3. Delete a section if it has nothing to say. "Check these", "Tech stack" and "Detail files" are always present.
4. The detail files (`references/detail-files.md`) do not count in these limits.
5. If the file is over the limit, you describe too much detail. Keep only what changes how the system is built.
   Rules for the code go in the detail files, not here.

## Template

Copy the structure below. Replace the text in angle brackets.

````markdown
# <System name>: architecture

Status: draft
Mode: <guided or expert>
Input: <path of the system spec>, <number> feature specs

<Max 2 sentences: what the system is made of, in simple words.>

## Check these

- <Choice that is risky or hard to undo. Say why it matters in a few words.>

## Conflicts

- <Requirement from the functional files that is not possible, too expensive or not clear.> Proposal: <change>.

## Tech stack

| Area | Choice | Reason |
|------|--------|--------|
| <frontend, backend, database, login, hosting, ...> | <technology> | <one line> |
| Code structure | <style, for example clean architecture> | <one line> |

## Detail files

- `code-structure.md`: modules, layers, dependency rules, folders, naming, reference slice.
- `interfaces.md`: API rules, API groups, events, external systems.
- `data-model.md`: entities, owner modules, relations, data rules.
- `conventions.md`: errors, validation, security, logging, tests, allowed libraries.
- `improvements.md`: proposals to improve the existing code.

## System parts

- <Part>: <its job, in one line.>

```mermaid
flowchart LR
  <part> --> <part>
```

## Data storage

- <Business object or group>: <where it is stored and why.>

## Integrations

- <Other system>: <how the system connects to it.>

## Quality needs

| Need | How the architecture meets it |
|------|-------------------------------|
| <need from the spec> | <one line> |

## Security

- <Login, roles, private data: how each is handled.>

## Deployment

- <Hosting, environments, how a new version goes live.>

## Decisions

### D1: <Decision>

Options: <option A>, <option B>, <option C>
Choice: <option> (<chosen by the user, chosen by AI or found in code>)
Reason: <one line>
Consequence: <what this choice makes easy or hard later>

## Feature map

| Feature | Parts |
|---------|-------|
| <ID> <feature name> | <parts this feature changes> |

## Later

- <Part or change that is not needed now, and when to add it.>

## Open questions

- <Question> (owner: <name or "user">)
````

## Rules for each section

1. Check these: List the decisions from "Decisions that are hard to undo" in `stack-rules.md`, and each other risky choice. Max 6 items.
2. Conflicts: Only real problems. If there are none, delete the section.
3. Tech stack: One row per area. In guided mode, explain each technology name in a few words.
   Always add the row "Code structure" with the style from `code-structure.md`.
4. Detail files: One line per file that exists. Delete the line of `data-model.md` if the system has no database.
   Delete the line of `improvements.md` if the system had no code.
5. System parts: Max 8 parts. A part is a large block: application, database, external service. Not a class or a module.
   Add a mermaid diagram only if it helps. Max 12 lines.
6. Data storage: Use the business objects of the spec. No tables or columns here. The data model is in `data-model.md`.
7. Integrations: Each "Other system" of the spec has a line. The protocol details are in `interfaces.md`.
8. Quality needs: Each quality need of the spec has a row.
9. Security: Map each role of the spec to how the system checks it.
10. Deployment: Guided mode: 1 or 2 lines. Expert mode: environments, CI/CD and release.
11. Decisions: Expert mode only. One block per important decision.
12. Feature map: Each feature of the spec has a row. This helps to plan the technical work per ticket.
13. Later: Mostly for prototypes. Parts that a real production system needs.
14. Open questions: Only real questions. Give each one an owner.

## Example (guided mode)

````markdown
# Team time: architecture

Status: draft
Mode: guided
Input: aide-docs/specs/spec.md, 5 feature specs

Team time is one web application with one database. It runs on Azure, which the company already uses.

## Check these

- One web application, not several services (chosen by AI). Simple to build and run for 50 users.
- Next.js for the whole application (chosen by AI). Changing it later means a rewrite.
- PostgreSQL as the database (chosen by AI). Changing it later needs a data migration.
- Hosting on Azure, because the company already uses it.
- Feature folders with 3 layers (chosen by AI). Agents follow this structure, so a change later touches all code.

## Tech stack

| Area | Choice | Reason |
|------|--------|--------|
| Application | Next.js (a framework for web applications) | One language for pages and server, many developers know it |
| Database | PostgreSQL (a database) | Free, reliable, good for reports |
| Login | Microsoft Entra ID (the company login) | Required by the spec |
| Hosting | Azure App Service (hosting for web applications) | The company already uses Azure |
| Code structure | Feature folders with 3 layers: pages, business rules, data access | Simple, and each layer has one job |

## Detail files

- `code-structure.md`: modules, layers, dependency rules, folders, naming, reference slice.
- `interfaces.md`: API rules, API groups, external systems.
- `data-model.md`: entities, owner modules, relations, data rules.
- `conventions.md`: errors, validation, security, logging, tests, allowed libraries.

## System parts

- Web application: pages for all roles and the business rules.
- Database: hours, projects, teams and users.
- Microsoft Entra ID: checks who the user is.

## Quality needs

| Need | How the architecture meets it |
|------|-------------------------------|
| Report for 50 people and 12 months in max 3 s | The database sums the hours. 50 people is a small amount of data. |

## Security

- Team member, team lead and admin: the application reads the role from the company login and checks it on each action.

## Deployment

- One test and one production environment on Azure. A new version goes live from the main branch.

## Feature map

| Feature | Parts |
|---------|-------|
| F1 Log in with a company account | Web application, Microsoft Entra ID |
| F2 Manage teams and projects | Web application, database |
| F3 Log daily hours | Web application, database |
| F4 View the team report | Web application, database |
| F5 Export the team report to CSV | Web application |

## Later

- Daily database backups to a second region, if the data becomes critical.
````
