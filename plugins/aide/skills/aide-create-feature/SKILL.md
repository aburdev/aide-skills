---
name: aide-create-feature
description: Write the detailed functional spec of one feature from the system spec, with behavior scenarios in Gherkin (Given-When-Then), to a Markdown file. Use when the user says "create feature", "spec feature F3", "define the next feature", or runs /aide-create-feature after aide-create-spec. Works on one feature at a time, so the user can review and confirm each one. Functional only, can be written with a non-technical person. The output is the input for the aide-create-tickets skill.
license: Apache-2.0
metadata:
  author: Avram Burdev
  source: https://github.com/aburdev/aide-skills
---

# Create feature

Write the detailed functional spec of one feature from the system spec.
The core of the feature spec is a set of Gherkin scenarios (Given-When-Then). They define the behavior and are the base for tests.
A human must be able to read and review one feature spec in 5 minutes.

The feature spec is functional: what the feature must do, not how to build it.
The person who writes it with you can be non-technical: a product owner, a manager or a stakeholder.
Technical design comes later, in a separate architecture step.

Work on one feature per run. The user reviews and confirms each feature before the next one.

## Claude Code and Codex

This skill works in Claude Code and in Codex.

1. To ask closed questions, use the question tool you have: `AskUserQuestion` in Claude Code, `request_user_input` in Codex.
   If you have no question tool, ask in plain text with numbered options. Put the recommended option first.
   Then end your turn and wait for the answer. Do not pick an option for the user.
2. This file writes skill names in the Claude Code form, for example `/aide-create-spec`.
   In Codex, write `$` in place of `/`, for example `$aide-create-spec`.
   A plugin skill can show with the plugin name first, for example `/aide:aide-create-spec`. Use the name from the skill list of the tool.

## Rules for all text you write

Read `references/writing-rules.md` before you write anything.
Apply it to every question, status update and to the feature spec.

## Step 1: Find the spec and the feature

1. Read the system spec. Use `aide-docs/specs/spec.md`, unless the user gives another path.
2. If there is no system spec:
   - If the user has a brief for one feature only (from `aide-interview-me`), use the brief. Use the ID "F1". Skip step 6.
   - If not, tell the user to run `/aide-create-spec` first. Stop.
3. If the user gives a feature ID (for example "F3"), use that feature.
4. If not, suggest the first feature with status "todo" in the build order. Ask the user to confirm it.
5. If the feature depends on a feature that has status "todo", tell the user. Continue only if the user says so.

## Step 2: Read the context

1. From the system spec, read the parts that touch this feature: scope, roles, data, quality needs, constraints.
2. Read the feature specs of the features this one depends on. Use the same terms and data names.
3. If the system already has code, look at it only to see what the feature already does today. Keep it short.
   If the feature has the status "built", the code already has it. Write the spec for the behavior after the change:
   the behavior of today plus the change the user wants. Tag each scenario that already works with `@built`.
4. Do not ask what you can find in the spec, the feature specs or the code.

## Step 3: Fill the gaps

1. Read `references/feature-template.md`.
2. Find what you do not know yet: business rules, permissions, limits, error cases, data.
3. Ask only about gaps that change the behavior. Ask max 7 questions.
4. Ask one question per message, or up to 3 closed questions in one call of the question tool.
5. Give your own recommendation with each question. Put the recommended option first.
6. Ask in business words. Do not ask about tech stack, databases, APIs or code design.
7. If the user does not know, make a choice, mark it "(assumed)" and continue.

## Step 4: Write the scenarios

1. Read `references/gherkin-rules.md`.
2. Write the scenarios with the rules in that file.
3. Start with the main success case. Then add one scenario for each rule and each likely error case.
4. Write 3 to 12 scenarios. If you need more than 12, the feature is too big.
   Tell the user and suggest how to split it in the system spec.

## Step 5: Write the feature file

1. Always write the feature spec to a separate Markdown file. Never write it only in the chat.
2. Each feature has its own folder: `aide-docs/specs/feature/<ID>-<short-name>/`. Write the spec to `spec.md` in that folder.
   Example: `aide-docs/specs/feature/F3-log-daily-hours/spec.md`.
   The folder holds all files of the feature. Other skills add files later, for example `tasks/` from `aide-create-tickets`.
3. If the file already exists, ask the user: update it, or stop.
4. Write the feature spec in the template. Respect the size limits.
   Write only functional requirements, in business words. No APIs, databases, system parts or class names.
5. Mark each guess with "(assumed)". List every "(assumed)" item and every risky decision in "Check these".
6. Set "Status: draft".
7. Do the final check in `references/writing-rules.md`.

## Step 6: Update the system spec

1. In the feature table of the system spec, set the status of this feature to "draft".
2. Do not change anything else in the system spec without the user's OK.
3. If this feature shows that the system spec is wrong or not complete, tell the user.
   Examples: a new feature is needed, a scope item is missing, a dependency is wrong.
   Propose the change in one or two lines. Apply it only if the user says yes.

## Step 7: Tell the user

Do not copy the feature spec into the chat. Write only this, in max 10 lines:

1. The path of the feature file.
2. The number of scenarios.
3. The items from "Check these".
4. Ask: "Read the file and tell me what to change."

## Step 8: Apply changes

1. The user can ask for changes as many times as they want.
2. Apply each change to the feature file. Do not write a new file.
3. In the chat, show only the changed lines. Do not show the full feature spec.
4. Keep "Check these" and "Open questions" up to date after each change.
5. When the user confirms the feature, set "Status: confirmed (<today's date>)" in the feature file.
   Also set the status to "confirmed" in the feature table of the system spec.

## Step 9: Next step

Tell the user the next step in one line:

1. If this feature is confirmed: "Next: run `/aide-create-tickets <ID>` to split this feature into tickets."
   If a feature still has status "todo", also name it: "Or run `/aide-create-feature <next ID>`."
2. If this feature is not confirmed yet, ask the user to review it first.

Do not create tickets. That is for `aide-create-tickets`.

## Language

1. Ask questions in the language the user writes in.
2. Write the feature spec and the scenarios in English, unless the user asks for another language.
