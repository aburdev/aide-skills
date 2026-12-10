---
name: aide-dev-create-tests
description: Keep a human-readable contract of the end-to-end (e2e) tests of one ticket, as simple "Given, When, Then" tables in a Markdown file in the tests folder next to the ticket. Use during implementation, each time you write, change or remove e2e tests for a ticket, before you change the test code. Also use when the user asks "which cases are tested", "what did you change in the tests" or "check the tests against the test cases". The user reads this file instead of the test code to see what is covered and what the AI changed. E2e only, no unit tests. Not part of the spec flow.
license: Apache-2.0
metadata:
  author: Avram Burdev
  source: https://github.com/aburdev/aide-skills
---

# Create tests

Keep the e2e test cases of one ticket in a short table: if this is true and the role does this, then the role sees that.
The file is a contract between the user and the AI that writes the code.
The user reads the file, not the test code, to see what is covered and what changed.

Use this skill during implementation. It is not a step of the spec flow.
Each e2e test in the code has one test case in the file. Change the file first, then the test code.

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

## Rules for all text you write

Read `references/writing-rules.md` before you write anything.
Apply it to every test case and to each report to the user.

## Step 1: Choose the mode

1. Write: you start the e2e tests of a ticket, or you add, change or remove e2e tests.
2. Check: the user asks if the test code still matches the test cases. Go to `references/check.md`.

## Step 2: Find the ticket

1. Use the ticket you implement. If you do not know which one, ask the user for the ticket ID.
2. Find the ticket file `<ticket ID>-*.md` in `aide-docs/specs/feature/*/tasks/`, `aide-docs/architecture/tasks/` or `aide-docs/design/tasks/`.
   If the tickets are in a ticket system, use the link in `overview.md` of that tasks folder.
3. Read the ticket: goal, "Out" line and all scenarios.
4. Read the feature spec: rules and data. The rules give the limits for the boundary cases.
   A technical ticket keeps the behavior, so it usually needs no new e2e cases.
   Write cases for it only if it adds tests for the current behavior. Use the acceptance criteria in place of scenarios.
5. If there is no ticket, ask the user what the tests must cover. Use the feature ID and "T0" as the ticket ID.

## Step 3: Write or update the test cases

1. Read `references/test-case-rules.md`.
2. The file is `tests/<name of the ticket file>` in the tasks folder of the ticket,
   for example `aide-docs/specs/feature/F3-log-daily-hours/tasks/tests/F3-T1-log-hours-for-a-day.md`
   or `aide-docs/architecture/tasks/tests/A2-T1-move-billing-rules.md`.
3. If the file does not exist, read `references/test-file-template.md` and write it. Set "Review" to "new" in each row.
4. If the file exists, follow the change rules in `references/contract.md`.
5. Do this before you write or change the test code.
6. Do not change the ticket, the feature spec or the overview.
   If a test case needs a behavior that has no scenario in the ticket, tell the user. The spec is not complete.

## Step 4: Write the test code

1. Write one e2e test for each test case. Start the test name with the case ID, for example "F3-T1-C2".
2. Use the values of the case. Check each result in "Then", nothing less.
3. When the test exists, set "Code" to "yes". Put the path of the test file in "Test code".
4. If a test fails, fix the code. Change the case only if the user agrees that the case is wrong.

## Step 5: Tell the user

At the end of your work on the ticket, write max 6 lines about the tests:

1. The path of the test case file.
2. The number of new, changed and removed cases.
   The result of the last e2e run.
3. The items from "Check these", if any.
4. Ask the user to check the rows with "Review: new" or "Review: changed".

When the user says a row is right, set "Review" to "ok".

## Step 6: Add the contract to the project

The skill works best when the project tells each AI to use it. Do this once per project:

1. Look for the heading "E2E test cases (aide)" in the project instructions file (`CLAUDE.md` or `AGENTS.md`).
2. If it is not there, show the block from `references/contract.md` and ask the user to add it.
3. Add it only if the user says yes. Do not ask again in the same session.

## Language

Write the test cases in English, unless the user asks for another language.
