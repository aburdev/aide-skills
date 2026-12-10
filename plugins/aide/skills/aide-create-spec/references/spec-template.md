# Spec template

## Size limits

1. A normal system: max 70 lines. A small system: max 45 lines.
2. Each section: max 6 bullets. Each bullet: max 1 sentence (2 if really needed).
3. Delete a section if it has nothing to say. "Check these" and "Features" are always present.
4. If the spec is over the limit, the system is too big for one spec. Tell the user and suggest phases.

## Template

Copy the structure below. Replace the text in angle brackets.

```markdown
# <System name>: system spec

Status: draft
Input: <brief in chat, file path or ticket key>

<Max 2 sentences: what the system does and for whom.>

## Check these

- <Assumption or decision the human must confirm. Say why it matters in a few words.>

## Goal

- <The problem the system solves, and the result we expect. Use a number if you can.>

## Users and roles

- <Role>: <what this role does in the system.>

## Scope

In:
- <What the system does.>

Out:
- <What the system does not do. Name things a reader could expect.>

## Main flows

1. <Flow name>: <the main steps, from the user's point of view, in one line.>

## Data

- <Main business object>: <what information it holds, and where it comes from.>

## Other systems

- <System the business already uses>: <what information goes in or out.>

## Quality needs

- <Need with a number, in business words: how fast, how many users, when available, which data is private.>

## Constraints

- <Rule from the business: deadline, budget, law, company rule, a system the business must use.>

## Features

| ID | Feature | Depends on | Status |
|----|---------|------------|--------|
| F1 | <Verb + object: what the user can do> | - | todo |

## Open questions

- <Question> (owner: <name or "user">)
```

## Rules for each section

1. Check these: List every "(assumed)" item and each decision that is risky or hard to undo. Max 6 items.
   If there are none, write "Nothing assumed. All items came from the brief or the user."
2. Goal: Use the real reason from the brief. Do not make it sound bigger than it is.
3. Users and roles: Only roles that do different things. Merge roles that do the same things.
4. Scope: "Out" is as important as "In". It stops scope creep.
5. Main flows: Max 4 flows. Describe what the users do and get. Not what the system does inside.
6. Data: Only the main business objects, in business terms. No field types, no tables.
7. Other systems: Only systems the business already uses or must use. Describe the information, not the technical connection.
8. Quality needs: Only needs with a number that a business person can check ("The report opens in max 3 s").
   Do not write "fast", "secure" or "scalable" without a number.
9. Constraints: Only rules that come from the business. A technical choice is not a constraint,
   unless the business requires it ("We must use the company Microsoft login").
10. Features: Follow `feature-split.md`. The table is the plan for `aide-create-feature`.
    Status values: "built" (in the code, no feature spec yet), "todo" (no feature spec yet), "draft" (feature spec written), "confirmed" (user confirmed it).
    `aide-create-spec` sets every feature to "todo", or to "built" if the code already has it. `aide-create-feature` changes it later.
11. Open questions: Only real questions that are not answered. Give each one an owner.

## What does not go in the spec

Feature details go in the feature spec from `aide-create-feature`:

1. Detailed business rules and edge cases of one feature.
2. Behavior scenarios and acceptance criteria.
3. The fields of each business object.

Technical design goes in the later architecture step. It never goes in the spec:

1. Tech stack, frameworks, languages.
2. System parts: web app, API, database, services.
3. API endpoints, database tables, class names.
4. Screen layouts.

## Example

```markdown
# Team time: system spec

Status: draft
Input: brief in chat

Team time is a system where team members log work hours and team leads see and export team reports.

## Check these

- One company only. Other companies cannot use the same system (assumed). Changing this later is expensive.
- Login with the company Microsoft account only. No separate passwords.

## Goal

- Replace the shared Excel file. Team leads spend about 1 hour per month to build the report by hand.

## Users and roles

- Team member: logs own hours and sees own history.
- Team lead: sees and exports the hours of the team.
- Admin: manages teams and projects.

## Scope

In:
- Log hours per day and project.
- Team report with CSV export.
- Teams and projects management.

Out:
- Invoicing and billing.
- Mobile app (the system works in a phone browser).
- Import of old Excel data.

## Main flows

1. Log hours: the member logs in, selects a day and a project, enters the hours and sees the day total.
2. Team report: the lead selects a date range, sees the hours of the team and downloads them as CSV.

## Data

- Time entry: person, day, project, hours.
- Project: name, active or closed.
- Team: name, lead, members.

## Quality needs

- The report for 50 people and 12 months opens in max 3 s.

## Constraints

- Users log in with the company Microsoft account.
- First version is live by 1 March.

## Features

| ID | Feature | Depends on | Status |
|----|---------|------------|--------|
| F1 | Log in with a company account | - | todo |
| F2 | Manage teams and projects | F1 | todo |
| F3 | Log daily hours | F2 | todo |
| F4 | View the team report | F3 | todo |
| F5 | Export the team report to CSV | F4 | todo |

## Open questions

- Can a member change hours of a past month? (owner: user)
```
