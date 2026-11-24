# Brief template

## Size limits

1. A small idea: max 25 lines. A normal feature: max 50 lines.
2. Each section: max 5 bullets. Each bullet: max 1 sentence (2 if really needed).
3. Delete a section if it has nothing to say. "Check these" and "Done when" are always present.
4. If the brief is over the limit, the idea is too big. Tell the user and suggest a split.

## Template

Copy the structure below. Replace the text in angle brackets.

```markdown
# <Short name of the idea>

<One sentence: what we build and for whom.>

## Check these

- <Assumption or risky decision the human must confirm. Say why it matters in a few words.>

## Why

- <The problem today, and what it costs.>

## Scope

In:
- <What the first version does.>

Out:
- <What it does not do. Name things a reader could expect.>

## How it works

1. <Step of the main flow, from the user's point of view.>

## Rules and edge cases

- <Business rule, permission, limit or error case, with the expected result.>

## Done when

- [ ] <A check that a tester can do, with a clear result.>

## Open questions

- <Question> (owner: <name or "user">)
```

## Rules for each section

1. Check these: List every "(assumed)" item and each decision that is risky or hard to undo. Max 5 items. If there are none, write "Nothing assumed. All items came from the interview."
2. Why: Use the user's real reason. Do not make it sound bigger than it is.
3. Scope: "Out" is as important as "In". It stops scope creep.
4. How it works: Describe what the user does and sees. Not the code or the design of the system.
5. Done when: Each check has an action and an expected result. A tester can mark it pass or fail.
6. Open questions: Only real questions that are not answered. Give each one an owner.

## Example

```markdown
# Export of time reports to CSV

Team leads can download the time reports of their team as a CSV file.

## Check these

- Export includes only the last 12 months (assumed). Older data would need a slower query.
- Only team leads can export. Team members cannot export their own data.

## Why

- Team leads copy the report by hand into Excel each month. This takes about 1 hour per lead.

## Scope

In:
- One "Export CSV" button on the team report page.
- Columns: date, person, project, hours.

Out:
- PDF or Excel format.
- Scheduled or emailed exports.

## How it works

1. The team lead opens the team report and selects a date range.
2. The team lead clicks "Export CSV".
3. The browser downloads the file "time-report-<team>-<from>-<to>.csv".

## Rules and edge cases

- If the range has no data, the file has only the header row.
- If the range is over 12 months, the page shows "Select max 12 months."

## Done when

- [ ] A team lead exports 1 month and the file opens in Excel with correct hours.
- [ ] A team member does not see the "Export CSV" button.
- [ ] An empty range gives a file with only the header row.

## Open questions

- Must the CSV use comma or semicolon for European Excel? (owner: user)
```
