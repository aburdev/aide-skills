# Agent rules

Show this block to the user. Add it to the project instructions file only if the user says yes.
If the system has no `data-model.md`, delete its line.
If the architecture folder is not `aide-docs/architecture/`, change the paths.

```markdown
## Architecture rules (aide)

The architecture is in `aide-docs/architecture/`. Before you write code, read `architecture.md` and the files for your change:

- `code-structure.md`: modules, layers, dependency rules, folders, naming.
- `interfaces.md`: API rules, API groups, events, external systems.
- `data-model.md`: entities, owner modules, data rules.
- `conventions.md`: errors, validation, security, logging, tests, allowed libraries.

1. Follow these files. They win over your own habits and over old code that breaks them.
2. Put each piece of code in the module and the layer that the files give.
3. Copy the pattern of the reference slice in `code-structure.md`.
4. Do not add a library that is not in `conventions.md`. Ask the user first.
5. Do not change the architecture files, unless the user tells you to.
6. If a task needs to break a rule, stop. Tell the user the rule and the reason. Wait for a decision.
```
