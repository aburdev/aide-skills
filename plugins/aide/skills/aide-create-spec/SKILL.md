---
name: aide-create-spec
description: Write a short, high-level functional spec of a system from an idea brief to a Markdown file, and split the system into a list of features. Use when the user says "create spec", "write the spec", "spec this system", or has a brief from aide-interview-me and wants the next step. The spec is functional only and can be written with a non-technical person. Details of each feature are for the aide-create-feature skill. Technical design is for a later aide-architecture skill.
license: Apache-2.0
metadata:
  author: Avram Burdev
  source: https://github.com/aburdev/aide-skills
---

# Create spec

Write a high-level functional spec for the whole system. Then split the system into features.
A human must be able to read and review the spec in 5 minutes.

The spec is functional: what the system must do, for whom and why.
The person who writes the spec with you can be non-technical: a product owner, a manager or a stakeholder.

The spec does not say how to build the system. Technical design comes later, in a separate architecture step.
The spec does not say how each feature works in detail. Feature details come later, one feature at a time, with the `aide-create-feature` skill.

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
Apply it to every question, status update and to the spec.

## Step 1: Find the input

1. If a brief from `aide-interview-me` is in the chat, use it.
2. If the user gives a file path, a ticket key or a URL, read it with the tools you have.
3. If there is no brief, ask the user for one.
   If the user has only a short idea, suggest `/aide-interview-me` first. Continue only if the user says so.
4. If the system already has code, look at it only to see what the system already does.
   Keep it short. Do not describe the code in the spec.
5. If `aide-docs/specs/codebase-scan.md` exists, use it as the input in place of the brief.
   Read `references/existing-code.md` and follow it in each next step.

## Step 2: Fill the gaps

1. Read `references/spec-template.md`.
2. For each section, check if the input gives you enough to write it.
3. Ask only about gaps that block the spec. Ask max 5 questions. Do not interview the user again.
4. Ask one question per message, or up to 3 closed questions in one call of the question tool.
5. Give your own recommendation with each question. Put the recommended option first.
6. Ask in business words. Do not ask about tech stack, databases, APIs or code design.
7. If the user does not know, make a choice, mark it "(assumed)" and continue.

## Step 3: Split into features

1. Read `references/feature-split.md`.
2. Split the system into features with the rules in that file.
3. Give each feature an ID: F1, F2, F3. Never change or reuse an ID later. The `aide-create-feature` skill uses these IDs.

## Step 4: Write the spec file

1. Always write the spec to a separate Markdown file. Never write the full spec only in the chat.
2. Use the path `aide-docs/specs/spec.md` in the project root, unless the user gives another path.
3. If the file already exists, ask the user: update it, or write a new file with another name.
4. Write the spec in the template. Respect the size limits.
5. Write only functional requirements, in business words.
   Do not write tech stack, system parts, APIs, databases, screen layouts or class names.
6. Mark each guess with "(assumed)".
7. List every "(assumed)" item and every decision that is hard to undo in "Check these".
   This section tells the human what to review. It is the most important part of the spec.
8. Set "Status: draft".
9. Do the final check in `references/writing-rules.md`.

## Step 5: Tell the user

Do not copy the spec into the chat. Write only this, in max 10 lines:

1. The path of the spec file.
2. The number of features.
3. The items from "Check these".
4. Ask: "Read the file and tell me what to change."

## Step 6: Apply changes

1. The user can ask for changes as many times as they want.
2. Apply each change to the spec file. Do not write a new file.
3. In the chat, show only the changed lines. Do not show the full spec.
4. If a change adds, removes or splits a feature, update the feature table and keep the IDs stable.
   Give a new feature the next free ID. Do not reuse the ID of a removed feature.
5. Keep "Check these" and "Open questions" up to date after each change.
6. When the user confirms the spec, set "Status: confirmed (<today's date>)" in the file.

## Step 7: Ticket (optional)

1. If you have a tool for the ticket system, ask if the user also wants the spec in a ticket, for example an epic.
2. Change a ticket only if the user says yes.
3. Do not create tickets for the features. That is for `aide-create-tickets`.

## Step 8: Next step

Tell the user the next step in one line:
"Next: run `/aide-create-feature F1` to write the details of the first feature."
Use the first feature in the build order.

## Language

1. Ask questions in the language the user writes in.
2. Write the spec in English, unless the user asks for another language.
