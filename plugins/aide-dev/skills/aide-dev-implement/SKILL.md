---
name: aide-dev-implement
description: Build one ticket with the project agents, from code to review to QA. It starts the aide-dev-engineer agent once for each role the ticket needs (for example backend, then frontend), then the aide-dev-reviewer agent, then the aide-dev-qa agent, and sends the findings back to the engineer until the review and QA pass. Use when the user says "implement F3-T1", "build this ticket", "start the work on the ticket" or runs /aide-dev-implement. Needs the agents from /aide-setup-agents. Not part of the spec flow.
license: Apache-2.0
metadata:
  author: Avram Burdev
  source: https://github.com/aburdev/aide-skills
---

# Implement

Build one ticket with the agents of the project:

1. `aide-dev-engineer` writes the code and the tests, once for each role the ticket needs.
2. `aide-dev-reviewer` reviews the change.
3. `aide-dev-qa` checks that the integration and e2e tests cover each scenario (or acceptance criterion) and pass.

You run the flow in the main session. You start the agents, read their reports and send the findings back.
The agents cannot ask the user. You ask the user for them.
Do not write the code yourself. Keep your own work small: the agents do the work.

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
4. The agent files and the role map:
   In Claude Code, `.claude/agents/<agent>.md` and `.claude/agents/references/aide-roles.md`.
   In Codex, `.codex/agents/<agent>.toml` and `.codex/agents/references/aide-roles.md`.
5. To start an agent: in Claude Code, use the `Agent` tool with `subagent_type` set to the agent name, for example `aide-dev-engineer`.
   In Codex, ask Codex to spawn the custom agent by its name, for example "Spawn the aide-dev-engineer agent with this task: ...".
   Wait for the result of the agent before the next step.
   If Codex cannot start the custom agent by its name, start a default agent.
   Put the `developer_instructions` of the agent file at the top of its task.
6. If you cannot start agents (for example the subagents are turned off), tell the user in one line.
   Then do the work of each agent yourself, one after the other, with `/aide-dev-code`, `/aide-dev-review` and `/aide-dev-qa`.

## Technical tickets

A technical ticket has an ID that starts with "A" or "U", for example "A2-T1". It comes from an improvement proposal, not from a feature.
It has acceptance criteria (AC1, AC2) in place of scenarios, and a proposal in place of a feature spec.
For a technical ticket, read "scenario" as "acceptance criterion" and "feature spec" as "proposal" in this skill.
AC1 of each technical ticket says that the behavior does not change. Give QA the test proof of all integration and e2e tests of the roles, not only of the ticket.

## Rules for all text you write

Read `references/writing-rules.md` before you write anything.
Apply it to every question, status update and to the final report.

## Step 1: Find the ticket

1. Use the ticket ID the user gives. If there is none, ask the user for it.
2. Find the ticket file `<ticket ID>-*.md` in `aide-docs/specs/feature/*/tasks/`, `aide-docs/architecture/tasks/` or `aide-docs/design/tasks/`.
   If the tickets are in a ticket system, use the link in `overview.md` of that tasks folder.
3. If there is no ticket, tell the user to run `/aide-create-tickets` first. It is in the `aide` plugin. Stop.
4. Read the ticket: goal, "Out" line and all scenarios. Read the feature spec.
   For a technical ticket, read the "Area" line and the proposal. See "Technical tickets".

## Step 2: Check the setup

1. Check that the role map and the three agent files exist. See "Claude Code and Codex".
2. If one is missing, tell the user to run `/aide-setup-agents` first. Stop.
3. Read the role map.
4. If `aide-docs/architecture/` changed after the role map (use the git history), tell the user in one line. Suggest `/aide-setup-agents`. Continue.

## Step 3: Check the work tree

1. Get the base commit: `git rev-parse HEAD`. The reviewer compares the change with it.
2. Run `git status --short`. If there are changes that are not committed, ask the user:
   - Continue: the changes become part of the change to review.
   - Stop: the user commits or stashes them first.
3. If the project has no git repository, tell the user that the reviewer can only read the files the engineer reports. Continue.

## Step 4: Plan

1. Find the roles of the ticket: the roles whose folders the scenarios need. Use the role map.
   For a technical ticket, use the roles whose folders hold the "Area" of the ticket.
   Example: a scenario that shows new data on a screen needs the backend and the frontend.
2. Put the roles in the "Order" of the role map.
3. Look for questions in the ticket that change the code. Ask them now, before an agent starts.
4. Show the plan in max 6 lines: the ticket, the roles in order, the owner of the e2e tests, and the answers.
5. Ask the user with the question tool: "Start", "Change the roles" or "Stop".

## Step 5: Build

1. Read `references/tasks.md`. Write each task for an agent in the form of that file.
2. Start `aide-dev-engineer` once for each role, in the order of the plan. Wait for each report before the next role.
3. Read each report. Act on it with the rules in `references/flow.md`.
4. Tell the user one line after each report, for example "Backend done: 9 files, 14 tests passed."

## Step 6: Review

1. Start `aide-dev-reviewer` with the ticket and the base commit.
2. If the verdict is "fix", start `aide-dev-engineer` for each role with blocker or major findings. Give the role only its findings.
3. Then start `aide-dev-reviewer` again. Give it the old findings, so it checks the fixes first.
4. Max 3 reviews. After the third review with the verdict "fix", stop the loop. Ask the user what to do.

## Step 7: QA

1. Start `aide-dev-qa` with the ticket and the test proof from the engineers.
   The test proof is the integration and e2e lines under "Tests" of the newest engineer report of each role.
2. If the verdict is "fail", start `aide-dev-engineer` for each role in "Who fixes". Give the role only its gaps.
3. Then start `aide-dev-reviewer` once for the fix, and `aide-dev-qa` again.
4. Max 3 QA runs. After the third QA with the verdict "fail", stop the loop. Ask the user what to do.
5. If the verdict is "not verified", do not loop. Tell the user what is missing to run the tests.

## Step 8: Tell the user

1. Read `references/final-report.md`. Write the final report in that form. Max 15 lines.
2. Do not commit. The user decides when to commit.
3. Ask the user to check the items under "Check these".

## Language

1. Ask questions in the language the user writes in.
2. Write the tasks for the agents in English.
