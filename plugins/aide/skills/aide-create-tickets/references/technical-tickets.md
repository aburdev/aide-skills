# Technical tickets

Use this file in place of steps 2, 3 and 4 of `SKILL.md` when you make technical tickets.
Then continue with step 5 of `SKILL.md`.

A technical ticket changes the code, not the behavior. The behavior is what the user can do and the results the user gets.
A "U" ticket can also change the look (colors, sizes, focus), as its proposal says. Example: split a module, move code to the right layer, use the color tokens in the UI code.
It comes from one accepted improvement proposal:

- Architecture proposals have IDs that start with "A" (A1, A2). They are in `aide-docs/architecture/improvements.md`.
- Design proposals have IDs that start with "U" (U1, U2). They are in `aide-docs/design/improvements.md`.

## Step T1: Find the proposal

1. If there is no `aide-docs/architecture/architecture.md`, tell the user to run `/aide-architecture` first. Stop.
2. If the user gives a proposal ID, use that proposal.
3. If not, list the accepted proposals with "Tickets: -". Suggest the one with the highest priority. Ask the user to confirm it.
4. If the proposal has status "proposed", tell the user to accept it first:
   with `/aide-architecture` for an "A" proposal, with `/aide-create-design-system` for a "U" proposal.
   That skill also writes the new rule into its files. Stop.
5. If the proposal has status "rejected" or "done", tell the user. Stop.
6. If the proposal already has tickets (the "Tickets" line is not "-"), ask the user: update them, or stop.

## Step T2: Read the context

1. Read the proposal: problem, where, effect, change and rule.
2. "A" proposal: read `aide-docs/architecture/code-structure.md`, `aide-docs/architecture/conventions.md` and each file that the "Rule" line names.
3. "U" proposal: read `aide-docs/design/foundations.md`, `aide-docs/design/components.md` and each file that the "Rule" line names.
4. Read the code in "Where". Read only enough to split the work.
5. Find the tests that cover the code in "Where". Use the test folders and the test names.

## Step T3: Split into tickets

1. If the change also changes what the user can do, a flow, the content of a screen or a message, it is not technical.
   A "U" proposal with "Kind: functional" is never technical. A change of the look only (colors, sizes, focus) is technical.
   Tell the user to change the feature spec with `/aide-create-feature <ID>`, and then make functional tickets. Stop.
2. One ticket is one code change that a human can review in one sitting.
3. After each ticket, the build works and all tests pass. Never split so that the code is broken between two tickets.
4. If the code in "Where" has no tests, the first ticket adds tests for the current behavior.
   These tests protect the behavior during the change. Write it in "Check these".
5. Split by module or by area of the code. Do not split by layer if the code then does not build.
6. Order: tests for the current behavior first, then the change, then the removal of the old code.
7. A proposal usually has 1 to 5 tickets. Never more than 8. A small proposal is one ticket.
8. Give each ticket an ID: `<proposal ID>-T1`, `<proposal ID>-T2`. Never change or reuse an ID later.
9. Usually you need no questions. Ask max 3, only if the split is not clear.

Not a technical ticket: a new feature, a change of behavior, "write the docs", "update the libraries" without a proposal.

## Acceptance criteria

A technical ticket has no Gherkin scenarios. It has a checklist of acceptance criteria.

1. Each criterion is true or false. A person or an AI checks it by reading the code or by running a command.
2. Give each criterion an ID: AC1, AC2. The IDs are unique in the ticket.
3. AC1 is always: "The behavior does not change. All existing tests pass."
4. Write 2 to 6 criteria. Each one names the rule, the folder or the command.
5. Good: "No file in `billing/` imports from `orders/data/`." Bad: "The code is clean."

## Where the files go

1. "A" tickets go in `aide-docs/architecture/tasks/`. "U" tickets go in `aide-docs/design/tasks/`.
2. Name each ticket file `<ticket ID>-<short-name>.md`, for example `aide-docs/architecture/tasks/A2-T1-move-billing-rules.md`.
3. The folder has one `overview.md` for all proposals of the folder. Each proposal has its own section and status.
4. If `overview.md` already exists, add or update only the section of this proposal.
5. In step 6a and step 6b of `SKILL.md`, the "Status" line is the status line of the proposal section.

## Ticket template

Max 50 lines per ticket.

````markdown
# <Ticket ID>: <The change, in a few words>

Proposal: <proposal ID> <proposal title> (<path of the improvements file>)
Depends on: <ticket IDs, or "-">
Area: `<folder or module>`, `<folder or module>`

## Goal

<One sentence: what is better in the code when this ticket is done.>

## Rule

<The rule that the code follows after this ticket, and the file that holds it.>

## Out

- <What this ticket does not do, and which ticket does it.>

## Acceptance criteria

- [ ] AC1: The behavior does not change. All existing tests pass.
- [ ] AC2: <Criterion>
````

Rules for each part:

1. Title: the change, for example "Move the billing rules out of the controllers".
2. Goal: say what is better for the team or for the code, not the steps of the work.
3. Rule: copy the rule from the architecture or design file. Do not write a new rule in the ticket.
4. Out: leave out the section if nothing is near.
5. Do not write a plan of the code: no class names, no steps. The engineer plans the code.

## Overview template

````markdown
# <Architecture or Design> improvements: tasks

Improvements: <path of the improvements file>
Tickets in: <"local files" or the ticket system, project and parent item>

## <Proposal ID>: <proposal title>

Status: draft

Check these:

- <Guess or risky split the reviewer must confirm. Say why it matters in a few words.>

| ID | Ticket | Criteria | Depends on | Link |
|----|--------|----------|------------|------|
| <ticket ID> | <the change> | <number> | <IDs or "-"> | <link to the file or the item, or "-"> |
````

Rules:

1. Status: "draft" until the user confirms. Then "confirmed (<date>)".
2. Check these: max 5 items. If there is nothing, write "Nothing assumed. The split follows the proposal."
3. Use the build order. The first row is the first ticket to build.
