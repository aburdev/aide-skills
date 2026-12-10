---
name: aide-create-tickets
description: Split one confirmed feature spec into small functional tickets, or split one accepted improvement proposal (architecture or design) into small technical tickets. Write them as local Markdown files, or create them directly in the ticket system (JIRA, GitLab, GitHub, Azure DevOps) with a local overview that links to them. Use when the user says "create tickets", "split F3 into tickets", "make stories for this feature", "create tickets for A2", "make technical tickets", or runs /aide-create-tickets after aide-create-feature, aide-architecture or aide-create-design-system. A functional ticket is one business capability (for example log in and log out). A technical ticket is one code change that does not change the behavior (for example split a module). Both are easy to build, review and test.
license: Apache-2.0
metadata:
  author: Avram Burdev
  source: https://github.com/aburdev/aide-skills
---

# Create tickets

Split one feature into tickets. Each ticket is one business capability: actions on the same business object that follow the same business rules.

A feature is usually too big for one ticket. Small tickets give small code changes.
Small code changes are easy to review. One business logic per ticket is easy to test, by a human or by AI.
Do not split too much. Log in and log out are one ticket. Edit profile is a separate ticket, even when it comes right after the first login.

The skill makes two kinds of tickets:

1. Functional tickets: from a feature spec. What to build, not how. The person who reviews them can be non-technical.
2. Technical tickets: from an accepted improvement proposal in `aide-docs/architecture/improvements.md` or `aide-docs/design/improvements.md`.
   A technical ticket changes the code, not the behavior. Only after the architecture step.

Never put technical details in a functional ticket.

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
Apply it to every question, status update and ticket.

## Step 1: Choose the kind

1. If the user gives a feature ID (for example "F3") or says "feature", make functional tickets. Go to step 2.
2. If the user gives a proposal ID (for example "A2" or "U1") or says "technical", make technical tickets.
   Read `references/technical-tickets.md` and follow it in place of steps 2, 3 and 4.
   Then continue with step 5.
3. If it is not clear, ask the user with the question tool: "Functional tickets for a feature" or "Technical tickets for an improvement".

## Step 2: Find the feature

1. Use the system spec `aide-docs/specs/spec.md`, unless the user gives another path.
2. Each feature has a folder `aide-docs/specs/feature/<ID>-<short-name>/`. The feature spec is `spec.md` in that folder.
3. If the user gives a feature ID (for example "F3"), use that feature.
4. If not, suggest the first confirmed feature with "Tickets: -" in its header. Ask the user to confirm it.
5. If the feature spec has status "draft", tell the user. Continue only if the user says so.
6. If the feature already has tickets (the "Tickets" line is not "-"), ask the user: update them, or stop.
7. If there is no feature spec, tell the user to run `/aide-create-feature <ID>` first. Stop.

## Step 3: Read the context

1. Read the feature spec: scope, rules and all scenarios.
2. From the system spec, read the roles and the terms. Use the same words.
3. Read the feature specs of the features this one depends on. You may need their ticket IDs.

## Step 4: Split into tickets

1. Read `references/ticket-split.md`.
2. Split the feature with the rules in that file.
3. Give each ticket an ID: `<feature ID>-T1`, `<feature ID>-T2`. Never change or reuse an ID later.
4. Usually you need no questions. Ask max 3, only if the split is not clear.
5. If a ticket needs a behavior that has no scenario in the feature spec, the feature spec is not complete.
   Tell the user and propose the missing scenario in Gherkin.
   Add it to the feature spec only if the user says yes. Then set the feature status back to "draft".

## Step 5: Choose where the tickets go

1. Ask the user where to put the tickets:
   - Local files in the feature folder.
   - The ticket system. Offer this only if you have a tool for it. Recommend it if you have one.
2. For the ticket system, ask for the project and the parent item (for example an epic for the feature), if there is one.
3. Read `references/ticket-template.md` and `references/overview-template.md`.
   For technical tickets, use the templates in `references/technical-tickets.md`.
   Both options use the same ticket content.

Functional tickets go in the folder `tasks/` inside the feature folder, for example `aide-docs/specs/feature/F3-log-daily-hours/tasks/`.
Technical tickets go in `aide-docs/architecture/tasks/` or `aide-docs/design/tasks/`. See `references/technical-tickets.md`.
The file `tasks/overview.md` is always written. It lists all tickets with their links.

## Step 6a: Local files

1. Write one file per ticket in `tasks/`.
   Name it `<ticket ID>-<short-name>.md`, for example `tasks/F3-T1-log-hours-for-a-day.md`.
2. Write each ticket file in the ticket template.
3. Write `tasks/overview.md` in the overview template. Each link points to the local ticket file.
4. Set "Status: draft" in the overview. Do the final check in `references/writing-rules.md`.
5. Tell the user, in max 10 lines:
   - The path of the overview and the number of tickets.
   - The items from "Check these".
   - Ask: "Read the overview and the tickets and tell me what to change."
6. Apply each change to the files. In the chat, show only the changed lines.
7. When the user confirms, set "Status: confirmed (<today's date>)" in the overview.

## Step 6b: Ticket system

1. Write `tasks/overview.md` in the overview template. Set "Status: draft" and "Link: -" for each ticket.
2. Show the plan in the chat, in max 15 lines:
   - One line per ticket: ID, title and the scenario titles (or the number of criteria).
   - The project and the parent item.
   - The items from "Check these".
3. Change the plan until the user gives a clear yes. Create nothing before the yes.
4. Create one item per ticket with the content from the ticket template:
   - Title: `<ticket ID> <title>`, for example "F3-T1 Log hours for a day".
   - Description: goal, "Out" line, dependencies and the path of the feature spec or the proposal.
   - Acceptance criteria: the Gherkin block, or the checklist of a technical ticket. Use the acceptance criteria field if the ticket system has one.
     If not, put it at the end of the description.
5. Link each item to the parent item, if there is one. Link the dependencies, if the ticket system supports links.
6. In the overview, put the key and the URL of each item in the link column.
   Set "Status: confirmed (<today's date>)". Do not write local ticket files.
7. After the items exist, change them only when the user asks. Keep the overview up to date.

## Step 7: Update the source

1. Functional tickets: in the header of the feature spec, replace "Tickets: -" with `Tickets: tasks/overview.md`.
2. Technical tickets: in the proposal, replace "Tickets: -" with the ticket IDs.
3. Do not change anything else in the feature spec or in the improvements file without the user's OK.

## Step 8: Next step

Tell the user the next step in one line:

1. If a confirmed feature still has "Tickets: -": "Next: run `/aide-create-tickets <ID>`."
2. If a feature still has status "todo" or "draft": "Next: run `/aide-create-feature <ID>`."
3. If all features have tickets and there is no `aide-docs/architecture/architecture.md`: "The functional part is done. Next: run `/aide-architecture` for the technical part."
4. If an accepted proposal still has "Tickets: -": "Next: run `/aide-create-tickets <proposal ID>`."

## Language

1. Ask questions in the language the user writes in.
2. Write the tickets in English, unless the user asks for another language.
