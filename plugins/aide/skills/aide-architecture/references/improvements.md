# Improvements

Use these rules to find, write and accept proposals for a better architecture of existing code.
The file is `aide-docs/architecture/improvements.md`. Each proposal can become technical tickets with `/aide-create-tickets <proposal ID>`.

## What to look for

Check the code against the rules of the detail files and against `structure-rules.md`. Look for:

1. Code in the wrong layer or module. Example: business rules in a controller or in a screen.
2. Imports that break the dependency rules. Cycles between modules.
3. Two patterns for the same thing. Example: two ways to call the database.
4. Missing basics: no input validation, no error handling rule, secrets in the code, no tests for business rules.
5. Libraries that are old, not supported or used for the same job twice.
6. Parts that make a planned feature hard to build. Use the features with the status "todo" in the system spec.

## Rules

1. Write only a real problem that you can show in the code. Name the files or folders.
2. Do not write problems of taste or style that a formatter or a linter fixes.
3. Max 10 proposals. Keep the ones with the most effect. Join small problems of the same kind into one proposal.
4. A proposal must not change the behavior. If a fix changes the behavior, write it under "Conflicts" in `architecture.md`.
5. Give each proposal an ID: A1, A2, A3. Never change or reuse an ID later. A new proposal gets the next free ID.
6. Priority: "high" for security, data loss or a block for a planned feature. "medium" for a cost the team pays each week. "low" for the rest.
7. Size: "small" (one ticket), "medium" (2 to 4 tickets), "large" (5 or more tickets).
8. Set the status "proposed" for each new proposal. Never accept a proposal for the user.

## Template

````markdown
# <System name>: architecture improvements

Source: code of <today's date>, `aide-docs/architecture/architecture.md`

| ID | Proposal | Priority | Size | Status |
|----|----------|----------|------|--------|
| A1 | <title> | <high, medium or low> | <small, medium or large> | proposed |

## A1: <Title: the change, in a few words>

Status: proposed
Priority: <high, medium or low>
Size: <small, medium or large>
Tickets: -

Problem: <One or two sentences: what is wrong in the code today.>
Where: `<folder or file>`, `<folder or file>`
Effect: <What this costs the users or the team.>
Change: <The proposed change, in one or two sentences.>
Rule: <The rule in the architecture files after the change, and the file. Or "no new rule": the code then follows a rule that exists.>
````

Order the proposals by priority. Max 12 lines per proposal.

## Accept a proposal

The user decides. When the user accepts a proposal:

1. Set "Status: accepted (<today's date>)" in the proposal and in the table.
2. If the proposal has a new rule, write the rule into the right architecture file now.
   From now on, new code follows the new rule. The old code follows it after the tickets of the proposal.
3. In that architecture file, write one line under the rule: "Old code in `<folder>` does not follow this rule yet (<proposal ID>)."
4. Tell the user the next step: "Next: run `/aide-create-tickets <proposal ID>`."

When the user rejects a proposal, set "Status: rejected". Keep the proposal in the file, so the AI does not propose it again.

When all tickets of a proposal are done, set "Status: done (<today's date>)".
Remove the line "Old code ... does not follow this rule yet" from the architecture file.
