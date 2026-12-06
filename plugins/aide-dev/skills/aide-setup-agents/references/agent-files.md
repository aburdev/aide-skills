# Agent files

Write the files only for the tool you run in. Use the section of that tool.

## Files

| Agent | Body | Claude Code | Codex |
|-------|------|-------------|-------|
| `aide-dev-engineer` | `assets/engineer.md` | `.claude/agents/aide-dev-engineer.md` | `.codex/agents/aide-dev-engineer.toml` |
| `aide-dev-reviewer` | `assets/reviewer.md` | `.claude/agents/aide-dev-reviewer.md` | `.codex/agents/aide-dev-reviewer.toml` |
| `aide-dev-qa` | `assets/qa.md` | `.claude/agents/aide-dev-qa.md` | `.codex/agents/aide-dev-qa.toml` |
| role map | `assets/roles-template.md` | `.claude/agents/references/aide-roles.md` | `.codex/agents/references/aide-roles.md` |

The role map has no frontmatter. So the tool does not load it as an agent.

## Fill in the body

1. Replace each text in angle brackets. Delete a line that has nothing to say.
2. Skill names: use the name the tool shows in its skill list.
   - The aide skills are in the skills folder of the project: `/aide-dev-code` in Claude Code, `$aide-dev-code` in Codex.
   - The aide skills come from the aide-dev plugin: `/aide-dev:aide-dev-code` in Claude Code, `$aide-dev:aide-dev-code` in Codex.
   - If both exist, use the name without the plugin. The team commits the project copies, so each person has them.
3. "Roles of this project": one line per role, from the role map. Keep it short. The role map has the details.
4. "Project notes": keep the text of the old file, if there is one. Else keep the line in angle brackets as it is.

## Descriptions

Use these descriptions as they are. They tell the tool when to use the agent.

- engineer: "Engineer of this project. Writes the code and the tests of one ticket in one role (for example backend or frontend), with the role map from aide-setup-agents. Started by /aide-dev-implement."
- reviewer: "Reviewer of this project. Reviews the code change of one ticket against the ticket, the architecture, the design system and the skills of each role. Does not change files. Started by /aide-dev-implement."
- qa: "QA of this project. Checks that the integration and e2e tests of one ticket cover each scenario (or acceptance criterion) and pass on the current code. Does not change any file. Started by /aide-dev-implement."

In Codex, write `$` in place of `/` in the descriptions.

## Claude Code

A Markdown file with YAML frontmatter. The body comes after the frontmatter.

```markdown
---
name: aide-dev-engineer
description: <description>
skills:
  - <aide-dev-code>
  - <aide-dev-create-tests>
---

<body>
```

1. `skills` loads the full text of each skill when the agent starts. Use the skill names without `/`.
   For skills from the plugin, write `aide-dev:aide-dev-code`.
2. Preload only the aide skill of the agent:
   - engineer: `aide-dev-code` and `aide-dev-create-tests`.
   - reviewer: `aide-dev-review`.
   - qa: `aide-dev-qa`.
3. Do not preload the skills of the roles. The engineer loads only the skills of its role, when it knows the role.
   Exception: if the project has one role, also preload the skills of that role for each agent that uses them.
4. Reviewer: add `disallowedTools: Edit, Write, NotebookEdit`. The reviewer does not change files.
5. Do not set `model`. The agent uses the model of the session.

## Codex

A TOML file. The body goes in `developer_instructions`.

```toml
name = "aide-dev-engineer"
description = "<description>"
developer_instructions = """
<body>
"""
```

1. `name`, `description` and `developer_instructions` are required.
2. The agent gets the skills of the session. Do not add a skill list.
3. The body must not contain three double quotes in a row.
4. Do not set `model`, `sandbox_mode` or other keys. The agent uses the settings of the session.
5. The reviewer and QA cannot be made read-only in the file. Their body tells them not to change files.
