# Overview template

The file `tasks/overview.md` lists all tickets of one feature. It is the place to track them.
It is always written: for local tickets and for tickets in the ticket system.

## Size limits

1. One table row per ticket.
2. "Check these": max 5 items.
3. No ticket content in the overview. The content is in the ticket files or in the ticket system.

## Template

Copy the structure below. Replace the text in angle brackets.

```markdown
# <Feature ID>: <Feature name>: tasks

Status: draft
Feature spec: <path of the feature spec>
Tickets in: <"local files" or the ticket system, project and parent item>

## Check these

- <Guess or risky split the reviewer must confirm. Say why it matters in a few words.>

## Tickets

| ID | Ticket | Scenarios | Depends on | Link |
|----|--------|-----------|------------|------|
| <ticket ID> | <business capability> | <number> | <IDs or "-"> | <link to the file or the item, or "-"> |
```

## Rules for each part

1. Status: "draft" until the user confirms. Then "confirmed (<date>)".
2. Tickets in: Say where the tickets are, so a reader knows where to look.
3. Check these: If there is nothing, write "Nothing assumed. The split follows the feature spec."
4. Tickets: Use the build order. The first row is the main success case.
5. Link: For local files, a relative link to the ticket file. For the ticket system, the key with the URL.

## Example: local files

```markdown
# F3: Log daily hours: tasks

Status: draft
Feature spec: aide-docs/specs/feature/F3-log-daily-hours/spec.md
Tickets in: local files

## Check these

- The 24-hour limit has a scenario only for new hours. A change of hours can also go over 24 (assumed).
  Add a scenario for this to the feature spec?

## Tickets

| ID | Ticket | Scenarios | Depends on | Link |
|----|--------|-----------|------------|------|
| F3-T1 | Log hours for a day | 3 | F2 | [F3-T1](F3-T1-log-hours-for-a-day.md) |
| F3-T2 | Change and delete hours | 4 | F3-T1 | [F3-T2](F3-T2-change-and-delete-hours.md) |
```

## Example: ticket system

```markdown
| ID | Ticket | Scenarios | Depends on | Link |
|----|--------|-----------|------------|------|
| F3-T1 | Log hours for a day | 3 | F2 | [ABC-101](<URL of ABC-101>) |
```
