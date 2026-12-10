# Agent rules

Show this block to the user. Add it to the project instructions file only if the user says yes.
Use the paths and the skill names of the tool you run in (see "Claude Code and Codex" in SKILL.md).

```markdown
## Dev agents (aide)

The project has three dev agents: `aide-dev-engineer`, `aide-dev-reviewer` and `aide-dev-qa`.
The role map `<agent folder>/references/aide-roles.md` gives the roles of the system, with their folders, skills and commands.

1. To build a ticket, use `/aide-dev-implement <ticket ID>`. It runs the engineer, the reviewer and QA.
2. The engineer works in one role at a time. Use the role map to pick the role of a change.
3. Do not change the agent files or the role map by hand. Run `/aide-setup-agents` again.
   Notes of the team go in the "Project notes" section of an agent file.
4. After a change of the architecture or the skills of the team, run `/aide-setup-agents` again.
```
