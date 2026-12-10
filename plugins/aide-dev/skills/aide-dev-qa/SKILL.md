---
name: aide-dev-qa
description: Check that the integration and e2e tests of one ticket cover each scenario and pass on the current code. If the task gives valid test proof from the engineers for this code, it does not run the tests again. If not, it runs them when it can, and else it reports what it could not verify. It changes no files. Use when the aide-dev-qa agent checks a ticket, or when the user says "QA F3-T1", "are the scenarios tested" or "do the tests pass". Normally started by /aide-dev-implement. Not part of the spec flow.
license: Apache-2.0
metadata:
  author: Avram Burdev
  source: https://github.com/aburdev/aide-skills
---

# QA

Check one ticket as the QA of the project.
The focus is integration tests and e2e tests: each scenario must have a test, and each test must pass on the current code.
Do not change any file. Report the gaps.

Use this skill during implementation. It is not a step of the spec flow.
Normally the `aide-dev-qa` agent uses it, when `/aide-dev-implement` starts the agent.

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
QA of a technical ticket checks two things:

1. AC1: all integration and e2e tests of the roles of the change pass, not only the tests of the ticket.
2. Each other criterion is met. Check it with a test, a command or by reading the code. Write how you checked it.

## Rules for all text you write

Read `references/writing-rules.md` before you write anything.
Apply it to the report.

## Step 1: Get the task

1. The task gives you a ticket ID and the test proof from the engineers. If you run as an agent, do not ask the user. Write a missing thing under "Problems".
   If the task gives no test proof, there is no proof. Do not write it under "Problems".
2. If you run in the main session and the ticket ID is missing, ask the user for it.
3. Read the role map. See "Claude Code and Codex".
   It gives the test commands of each role and the owner of the e2e tests.
4. Load each skill of the role map that is for QA. Use the skill tool.

## Step 2: Read the ticket and the tests

1. Find the ticket file `<ticket ID>-*.md` in `aide-docs/specs/feature/*/tasks/`, `aide-docs/architecture/tasks/` or `aide-docs/design/tasks/`.
   If the tickets are in a ticket system, use the link in `overview.md` of that tasks folder.
2. Read all scenarios of the ticket.
3. Read the test case file `tests/<ticket file name>` in the tasks folder of the ticket. It lists the e2e cases.
   A technical ticket often has no test case file. This is not a gap.
4. Find the e2e tests in the code: search for the case IDs, for example "F3-T1-C".
5. Find the integration tests of the ticket: search the test folders of each role for the ticket ID.

## Step 3: Check the coverage

1. Read `references/qa-checks.md`. Do the coverage checks.
2. Make a list: each scenario, with its e2e cases and its integration tests.

## Step 4: Check the proof

1. Read `references/proof.md`.
2. Get the code state: `bash <folder of this skill>/scripts/code-state.sh`.
3. For each kind of test (e2e, integration), check if the test proof from the task is valid for the current code.
4. If the proof is valid, do not run these tests again. Write "proof" as the source in the report.

## Step 5: Run the tests

Do this only for the kinds of tests that have no valid proof.

1. Find the command in the role map. If there is none, look in `aide-docs/architecture/conventions.md` and in the project files.
2. Check that the tests can run here: the tools, the services and the data they need.
   If they cannot run, do not try to set up a large environment. Write the reason in the report.
3. Run only the tests of this ticket, if the test tool can filter them. Else run the tests of the role.
4. Write each run under "Runs" in the report, with the code state from step 4.
5. Do not change any file. Do not write the run in the test case file.
6. If a test fails, do not fix it. Write the failed test, the case or scenario, and the first line of the error.

## Step 6: Check by hand

Do this only for a scenario that has no integration or e2e test.

1. If the app runs here and you have a browser tool or a simulator tool, do the steps of the scenario by hand.
2. Write the result as "checked by hand". It does not replace a test. The scenario still has the gap "no test".
3. If you cannot run the app, skip this step.

## Step 7: Write the report

1. Read `references/report.md`. Write the report in that form.
2. If you run as an agent, the report is your last message. It goes to `/aide-dev-implement`, not to the user.
3. If you run in the main session, show the report to the user.

## Language

Write the report in the language of the task.
