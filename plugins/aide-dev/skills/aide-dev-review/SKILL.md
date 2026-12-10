---
name: aide-dev-review
description: Review the code change of one ticket against the ticket scenarios, the architecture rules, the design system and the skills of each role in the role map, and report findings with a severity. It does not change files. Use when the aide-dev-reviewer agent reviews a ticket, or when the user says "review the code of F3-T1" or "review my change against the architecture". Normally started by /aide-dev-implement. Not part of the spec flow.
license: Apache-2.0
metadata:
  author: Avram Burdev
  source: https://github.com/aburdev/aide-skills
---

# Review

Review the code change of one ticket, as the reviewer of the project.
Check that the change does what the ticket says and follows the rules of the project.
Report findings. Do not change files.

Use this skill during implementation. It is not a step of the spec flow.
Normally the `aide-dev-reviewer` agent uses it, when `/aide-dev-implement` starts the agent.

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
Check that the change keeps the behavior: no change to an API, a flow, the content of a screen, a message or a data rule.
A "U" ticket can change the look (colors, sizes, focus), as its "Rule" says.
A change of behavior in a technical ticket is a blocker.

## Rules for all text you write

Read `references/writing-rules.md` before you write anything.
Apply it to each finding and to the report.

## Step 1: Get the task

The task gives you a ticket ID and the change: a base commit, or a list of files.

1. If you run as an agent, do not ask the user. If something is missing, write it under "Problems" in the report.
2. If you run in the main session and the ticket ID is missing, ask the user for it.
3. Find the change: run `git diff <base commit>` and `git status --short`. New files that git does not track are part of the change.
   If the task gives no base, use the changes that are not committed.
4. If there is no change, write "No change to review." in the report. Stop.

## Step 2: Load the rules

1. Read the role map. See "Claude Code and Codex".
   If there is no role map, use only the files of the architecture and the design.
2. Find the roles of the change: the role whose folders hold each changed file.
3. For each of these roles, load each skill that is for the reviewer. Use the skill tool. Read the reference files of the role.
4. Read each file under "Always read" in the role map.

## Step 3: Read the ticket

1. Find the ticket file `<ticket ID>-*.md` in `aide-docs/specs/feature/*/tasks/`, `aide-docs/architecture/tasks/` or `aide-docs/design/tasks/`.
   If the tickets are in a ticket system, use the link in `overview.md` of that tasks folder.
2. Read the ticket: goal, "Out" line and all scenarios. Read the rules of the feature spec.
   For a technical ticket, read the "Rule" of the ticket and the proposal.
3. Read the test case file `tests/<ticket file name>` in the tasks folder of the ticket, if it exists.

## Step 4: Review

1. Read `references/review-checks.md`.
2. Read each changed file. Read the code around it when you need to understand it.
3. Do the checks in the order of the file. Write a finding only for a real problem that you can show in the code.
4. For each finding, name the rule and its file, or the scenario. Do not write findings about taste.
5. Do not change any file. Do not run commands that change files.

## Step 5: Write the report

1. Read `references/report.md`. Write the report in that form.
2. If you run as an agent, the report is your last message. It goes to `/aide-dev-implement`, not to the user.
3. If you run in the main session, show the report to the user. Ask which findings to fix.

## Language

Write the report in the language of the task.
