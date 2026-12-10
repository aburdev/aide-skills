---
name: aide-setup-agents
description: Set up the development agents of the project (aide-dev-engineer, aide-dev-reviewer, aide-dev-qa) from the architecture and the design system. It finds the roles of the system (for example backend .NET and frontend React, or only iOS Swift), links each role to its folders, commands, reference files and the skills of the team (for example react-rules, dotnet-rules), and writes the agent files and a role map. Use when the user says "set up the agents", "configure the dev agents", "add my skills to the agents", after /aide-architecture, or when the architecture or the skills change. Run it again to update.
license: Apache-2.0
metadata:
  author: Avram Burdev
  source: https://github.com/aburdev/aide-skills
---

# Set up agents

Set up the agents that build the tickets: `aide-dev-engineer`, `aide-dev-reviewer` and `aide-dev-qa`.
The agents are generic. This skill makes them fit the project:

1. It finds the roles of the system in the architecture, for example "backend: .NET" and "frontend: React".
2. It links each role to its folders, commands, reference files and the skills of the team.
3. It writes the role map and the three agent files.

The engineer reads the role map. Then it knows when it works as a backend engineer and when as a frontend engineer.
A system with one app, for example an iOS app in Swift, has one role.

Never change the functional files (`aide-docs/specs/`), the technical files (`aide-docs/architecture/`) or the design files (`aide-docs/design/`).

## Claude Code and Codex

This skill works in Claude Code and in Codex.

1. To ask closed questions, use the question tool you have: `AskUserQuestion` in Claude Code, `request_user_input` in Codex.
   If you have no question tool, ask in plain text with numbered options. Put the recommended option first.
   Then end your turn and wait for the answer. Do not pick an option for the user.
2. This file writes skill names in the Claude Code form, for example `/aide-create-spec`.
   In Codex, write `$` in place of `/`, for example `$aide-create-spec`.
   A plugin skill can show with the plugin name first, for example `/aide:aide-create-spec` or `/aide-dev:aide-dev-code`. Use the name from the skill list of the tool.
3. The project instructions file is `CLAUDE.md` in Claude Code and `AGENTS.md` in Codex.
   If the project has both files, use both.
4. The skills folder of the project: `.claude/skills/` in Claude Code, `.agents/skills/` in Codex.
5. The agent folder: `.claude/agents/` in Claude Code, `.codex/agents/` in Codex.
   The role map is `references/aide-roles.md` in the agent folder.
   The agent files are Markdown with frontmatter in Claude Code, and TOML in Codex. See `references/agent-files.md`.
   The role map of the other tool is in `.codex/agents/references/` (if you run in Claude Code) or `.claude/agents/references/` (if you run in Codex).
6. A sandbox can block writes to the agent folder. Then write the files outside the sandbox, with the approval of the user.
   In Claude Code, set `dangerouslyDisableSandbox` to `true`.
   In Codex, set `sandbox_permissions` to `"require_escalated"` and put a short question in `justification`.

## Rules for all text you write

Read `references/writing-rules.md` before you write anything.
Apply it to every question, status update, the role map and the agent files.
Write only about the tool you run in. Do not name the other tool, its folder or its commands.

## Step 1: Find the input

1. Read `aide-docs/architecture/architecture.md` and `aide-docs/architecture/code-structure.md`, unless the user gives another path.
2. If there is no architecture, tell the user to run `/aide-architecture` first. It is in the `aide` plugin. Stop.
3. Read `aide-docs/architecture/conventions.md`, `aide-docs/architecture/interfaces.md` and `aide-docs/architecture/data-model.md`, if they exist.
4. Read `aide-docs/design/design-system.md`, if it exists. Look if `aide-docs/design/ui/` exists.
5. If the project has code, look at it: the folders of each app, the build files and the test setup.
6. If the role map of this tool exists, read it and the agent files. This is an update. Go on, and keep the "Project notes" of each agent file.
7. If only the role map of the other tool exists, use it as the start. Then both tools have the same roles. See "Claude Code and Codex".

## Step 2: Find the roles

1. Read `references/role-rules.md`.
2. Make one role for each app of the system, with the rules of that file.
3. For each role, find the folders, the commands, the reference files and the tests it owns.
4. Set the order of the roles and the owner of the e2e tests.

## Step 3: Find the skills of the team

1. List the skills in the skills folder of the project. See "Claude Code and Codex". Skip the skills whose name starts with `aide-`.
2. Read the name and the description of each skill. Read more of the skill only if the description is not clear.
3. Link each skill to roles and agents with the rules in `references/role-rules.md`.
4. If a skill fits no role, put it in the list "Not used".

## Step 4: Ask the user

1. Show the roles in max 15 lines: for each role, the app, the stack, the folders and the skills with their agents.
   Show "Not used" skills and the owner of the e2e tests.
2. Ask with the question tool: "Write the agents", "Change the roles or the skills" or "Stop".
3. If the user wants a skill that is not in the skills folder, tell the user to put it there. Then run this skill again.
   The agents can only use skills that the tool loads.
4. Apply the changes the user asks for. Ask again until the user says "Write the agents".

## Step 5: Write the files

1. Read `references/agent-files.md`.
2. Write the role map from `assets/roles-template.md` to `references/aide-roles.md` in the agent folder.
3. Write the three agent files from `assets/engineer.md`, `assets/reviewer.md` and `assets/qa.md`, in the format of the tool.
4. If an agent file exists, keep its "Project notes" section as it is. Replace the rest.
5. If an agent file has other changes by the user, show them in one line each. Ask before you replace them.
6. If the sandbox blocks the writes, write the files again outside the sandbox. The tool asks the user to approve it. See "Claude Code and Codex".
7. If the tool cannot ask for approval, or the user does not approve, write the files to a temporary folder.
   Give the user the full copy command in a code block. Tell the user to run it in a terminal.

## Step 6: Add the rules to the project

Do this once per project:

1. Look for the heading "Dev agents (aide)" in the project instructions file (`CLAUDE.md` or `AGENTS.md`).
2. If it is not there, read `references/agent-rules.md`. Show the block and ask the user to add it.
3. Add it only if the user says yes. Do not ask again in the same session.

## Step 7: Tell the user

Write max 8 lines:

1. The paths of the role map and of the three agent files.
2. The roles, in one line each, with their skills.
3. The items that need a check, for example a command that you guessed, or a folder that does not exist yet.
4. Tell the user to commit the agent folder, so the team has the same agents.
5. Start a new session to load the agents.
6. Run this skill again after a change of the architecture or the skills.
7. The next step in one line: "Next: run `/aide-dev-implement <ticket ID>` to build a ticket."

## Language

1. Ask questions in the language the user writes in.
2. Write the role map and the agent files in English.
