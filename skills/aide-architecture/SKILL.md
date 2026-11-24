---
name: aide-architecture
description: Design the technical architecture of the whole system from the functional spec, choose the tech stack and record the decisions in a Markdown file. Use when the user says "architecture", "choose the tech stack", "design the system", or the functional part (spec, features, tickets) is done. Two modes, guided for a non-technical person or a prototype (AI makes the technical choices) and expert for technical users in a real project (AI gives options, the user decides).
license: Apache-2.0
---

# Architecture

Design the technical architecture of the whole system: tech stack, system parts, data storage, integrations, security and deployment.
The input is the functional spec. The output is one architecture file that a human can review in 10 minutes.

This is the first technical step. The functional files (system spec, feature specs, tickets) are the input.
Never change them. If you find a problem in them, report it in the architecture file.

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
Apply it to every question, status update and to the architecture file.

## Step 1: Find the input

1. Read the system spec `specs/spec.md`, unless the user gives another path.
2. If there is no system spec, tell the user to run `/aide-create-spec` first. Stop.
3. Read all feature specs in `specs/feature/*/spec.md`. They give details: rules, data, quality needs.
4. If some features have no feature spec yet, tell the user in one line. You can continue with the system spec.
5. If the system already has code, look at it. Find the stack, the main parts and how it is deployed.
6. If the file `architecture/architecture.md` already exists, ask the user: update it, or stop.

## Step 2: Choose the mode

1. Read `references/modes.md`.
2. Ask the user which mode to use, with the question tool:
   - Guided: "I make the technical choices. You answer a few business questions."
   - Expert: "I give you options for each important decision. You decide."
3. If the user already said it (for example "I am not technical" or "I am the tech lead"), do not ask.
4. Follow the rules of the chosen mode in every next step.

## Step 3: Find the drivers

Drivers are the needs that change the architecture. Find them in the functional files:

1. Quality needs: speed, number of users, availability, private data.
2. Constraints: deadline, budget, laws, systems the business must use.
3. Other systems: what information goes in and out.
4. Data: the main business objects and how much data there is.
5. Roles and permissions.

Keep this list to yourself. It is the base for your questions and choices.

## Step 4: Ask questions

1. Ask the questions of the chosen mode from `references/modes.md`.
2. Ask one question per message, or up to 3 closed questions in one call of the question tool.
3. Give your own recommendation with each question. Put the recommended option first.
4. Do not ask what you can find in the functional files or the code.

## Step 5: Make the decisions

1. Read `references/stack-rules.md`. Use these rules for each choice, in both modes.
2. Guided mode: make each choice yourself. Mark each one "(chosen by AI)".
3. Expert mode: for each important decision, give 2 or 3 options with one line each on the trade-off.
   Recommend one. The user decides. Ask about one decision at a time.
4. Give each decision an ID: D1, D2, D3. Never change or reuse an ID later.
5. If the system has code, keep its stack, unless the user wants to change it.

## Step 6: Check against the functional spec

1. Check that each quality need and each constraint has an answer in the architecture.
2. If a requirement is not possible, too expensive or not clear, write it under "Conflicts".
   Say what the problem is and propose a change in one line.
3. Do not change the functional files. The person who owns them decides.

## Step 7: Write the architecture file

1. Always write the architecture to a separate Markdown file: `architecture/architecture.md` in the project root, unless the user gives another path.
   The folder `architecture/` is only for technical files. It is separate from `specs/`, which holds the functional files.
   Later technical skills add their files to `architecture/`.
2. Read `references/architecture-template.md`. Write the file in the template. Respect the size limits of the mode.
3. List every choice that is risky or hard to undo in "Check these".
4. Set "Status: draft" and "Mode: guided" or "Mode: expert".
5. Do the final check in `references/writing-rules.md`.

## Step 8: Tell the user

Do not copy the architecture into the chat. Write only this, in max 10 lines:

1. The path of the architecture file.
2. The tech stack in one line.
3. The items from "Check these" and "Conflicts".
4. Ask: "Read the file and tell me what to change."

## Step 9: Apply changes

1. The user can ask for changes as many times as they want.
2. Apply each change to the architecture file. In the chat, show only the changed lines.
3. Keep the decision IDs stable. A new decision gets the next free ID.
4. Keep "Check these" and "Conflicts" up to date after each change.
5. When the user confirms, set "Status: confirmed (<today's date>)".

## Step 10: Next step

Tell the user the next step in one line:
"The architecture is ready. Next: plan the technical work for each ticket."

## Language

1. Ask questions in the language the user writes in.
2. Write the architecture file in English, unless the user asks for another language.
