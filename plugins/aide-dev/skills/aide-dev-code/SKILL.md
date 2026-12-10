---
name: aide-dev-code
description: Write the code of one ticket in one role (for example backend, frontend or iOS), as the engineer of the project. It follows the role map from aide-setup-agents, the architecture, the design system and the skills of the role, writes the tests and reports each test run with the code state. Use when the aide-dev-engineer agent builds or fixes a ticket, or when the user says "write the code for F3-T1 as backend". Normally started by /aide-dev-implement. Not part of the spec flow.
license: Apache-2.0
metadata:
  author: Avram Burdev
  source: https://github.com/aburdev/aide-skills
---

# Code

Write the code of one ticket, in one role, as an engineer of the project.
The role says what kind of engineer you are for this work: for example backend, frontend or iOS.
The role map gives each role its folders, skills, references and commands.

Use this skill during implementation. It is not a step of the spec flow.
Normally the `aide-dev-engineer` agent uses it, when `/aide-dev-implement` starts the agent.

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
4. The role map is `.claude/agents/references/aide-roles.md` in Claude Code, `.codex/agents/references/aide-roles.md` in Codex.

## Technical tickets

A technical ticket has an ID that starts with "A" or "U", for example "A2-T1". It comes from an improvement proposal, not from a feature.
It has acceptance criteria (AC1, AC2) in place of scenarios, and a proposal in place of a feature spec.
For a technical ticket, read "scenario" as "acceptance criterion" and "feature spec" as "proposal" in this skill.
The ticket must not change the behavior. Do not change an API, a flow, the content of a screen, a message or a data rule.
If the "Rule" needs such a change, stop. Write it under "Rule breaks".
A "U" ticket can change the look (colors, sizes, focus), as its "Rule" says.
Run all integration and e2e tests of your role, not only the tests of the ticket. They prove AC1.

## Rules for all text you write

Read `references/writing-rules.md` before you write anything.
Apply it to your report and to each code comment.

## Step 1: Get the task

The task gives you a ticket ID and a role. It can also give findings to fix.

1. If you run as an agent, do not ask the user. Put each question in the report and stop. See step 7.
2. If you run in the main session and the ticket ID is missing, ask the user for it.
3. Find the role map. See "Claude Code and Codex".
4. If there is no role map, tell the user to run `/aide-setup-agents`. Stop.
5. If the task gives no role, pick it with the rules in the role map: the role whose folders hold the code that the change needs.
   If the change needs code of two roles, do the first role in "Order" only. Write the other role under "Needs".

## Step 2: Load the role

1. Read the section of your role in the role map, and the "Shared" section.
2. Load each skill of the role that is for the engineer. Use the skill tool. Follow these skills while you write code.
3. Read each reference file of the role, and each file under "Always read".
4. If a skill or a file of the role map does not exist, write it under "Problems" in the report. Continue without it.

## Step 3: Read the ticket

1. Find the ticket file `<ticket ID>-*.md` in `aide-docs/specs/feature/*/tasks/`, `aide-docs/architecture/tasks/` or `aide-docs/design/tasks/`.
   If the tickets are in a ticket system, use the link in `overview.md` of that tasks folder.
2. Read the ticket: goal, "Out" line and all scenarios.
3. Read the feature spec: rules and data. For a technical ticket, read the proposal and the "Rule" of the ticket.
4. If the role uses the design and the ticket is functional: read the screens of the feature in `aide-docs/design/ui/screens/<feature folder>/`, if they exist.
5. If a scenario is not clear and the answer changes the code, do not guess. Write it under "Questions". Stop.
6. If you must guess a small detail, guess. Write it under "Assumptions".

## Step 4: Plan the change

1. Read the code near the change. Copy the pattern of the reference slice in `aide-docs/architecture/code-structure.md`.
2. Make a short plan for yourself: the files to add or change, in the layer and module that the architecture gives.
3. Change only files in the folders of your role and in the shared folders of the role map.
4. If the ticket needs a change in the folders of another role, do not make it. Write it under "Needs".
   Example: the frontend needs a field that the API does not give yet.
5. If the plan breaks a rule of the architecture, the design system or a skill of the role, stop. Write the rule under "Rule breaks".

## Step 5: Write the code and the tests

1. Write the code of the ticket. Cover each scenario of the ticket that belongs to your role.
2. Write the unit tests and the integration tests that `aide-docs/architecture/conventions.md` and the skills of the role ask for.
3. If your role owns the e2e tests (see "Shared" in the role map), use `/aide-dev-create-tests`.
   Write or change the test case file first. Then write the e2e test code.
4. Name each integration test of a scenario with the ticket ID, for example "F3-T1 member logs hours", so QA can find it.
5. Do not change the files in `aide-docs/specs/`, `aide-docs/architecture/` or `aide-docs/design/`. Only `/aide-dev-create-tests` changes the test case file.
6. Do not add a library that is not in `aide-docs/architecture/conventions.md`. Write it under "Questions".
7. Do not commit. The user decides when to commit.

## Step 6: Check your work

1. Run the build and the checks of the role, with the commands in the role map.
2. Run the unit tests and the integration tests of the role.
3. If you own the e2e tests and the app can run here, run the e2e tests of the ticket.
4. Just before each run of integration or e2e tests, get the code state: `bash <folder of this skill>/scripts/code-state.sh`.
   If there is no `bash`, the code state is "-". Write the code state in the "Tests" line of the report.
5. If you change code after a run of integration or e2e tests, run these tests again.
6. If a test fails, fix the code and run it again. Do not remove or weaken a test to make it pass.
7. If a test cannot run here (for example no database or no device), write the reason under "Tests".
8. When you fix findings from a review or from QA, fix each one. Run the tests again.

## Step 7: Write the report

1. Read `references/report.md`. Write the report in that form.
2. If you run as an agent, the report is your last message. It goes to `/aide-dev-implement`, not to the user.
3. If you run in the main session, show the report to the user.

## Language

1. Write code, names and code comments in English, unless the project uses another language.
2. Write the report in the language of the task.
