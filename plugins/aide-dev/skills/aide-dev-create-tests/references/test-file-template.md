# Test file template

One file holds the e2e test cases of one ticket. A human must be able to read it in 3 minutes.
The AI writes it during implementation, before the test code.

## Size limits

1. Max 15 test cases.
2. "Check these": max 5 items. "Not covered": max 5 items.
3. One table per scenario. One row per test case.
4. "Runs": max 5 rows.

## Template

Copy the structure below. Replace the text in angle brackets.

```markdown
# <Ticket ID>: <Ticket title>: e2e test cases

Ticket: <link to the ticket file, or the key and URL in the ticket system>
Test code: -

## Check these

- <Guess or missing limit the reviewer must confirm. Say why it matters in a few words.>

## <Scenario title, exactly as in the ticket>

| ID | Given | When | Then | Code | Review |
|----|-------|------|------|------|--------|
| <case ID> | <start state, or "-"> | <one action> | <result the role can see> | - | new |

## Not covered

- <Rule or data that has no e2e case, and why. Example: "Other wrong values for hours: unit level.">

## Runs

| Time | Code state | Tests | Command | Result |
|------|------------|-------|---------|--------|

## Changes

| Date | Case | Change | Why |
|------|------|--------|-----|
```

## Rules for each part

1. Test code: "-" until the first e2e test exists. Then the path of the e2e test file.
2. Check these: If there is nothing, write "Nothing assumed. All cases come from the ticket and the feature spec."
3. Scenario sections: Use the order of the scenarios in the ticket.
4. Code: "-" if there is no e2e test yet. "yes" when an e2e test with this case ID exists.
5. Review:
   - "new": the AI added the case. The user did not check it yet.
   - "ok": the user checked the case.
   - "changed": the AI changed the case. The user must check it.
6. Not covered: Delete the section if everything has an e2e case.
7. Runs: the proof that the tests ran. See `runs.md`.
8. Changes: One row for each changed or removed case. New cases need no row, "Review: new" shows them.
   The newest row goes at the top. Never delete a row. If there are no changes yet, keep the empty table.

## Example

```markdown
# F3-T1: Log hours for a day: e2e test cases

Ticket: [F3-T1](../F3-T1-log-hours-for-a-day.md)
Test code: e2e/hours/log-hours.spec.ts

## Check these

- The 24-hour limit counts all projects of the day (assumed from the feature rules).

## Member logs hours for a day

| ID | Given | When | Then | Code | Review |
|----|-------|------|------|------|--------|
| F3-T1-C1 | the project "Alpha" is active | the member logs 8 hours on "Alpha" for 20 November | the member sees 8 hours on "Alpha" and the day total is 8 hours | yes | ok |

## Member cannot log more than 24 hours on one day

| ID | Given | When | Then | Code | Review |
|----|-------|------|------|------|--------|
| F3-T1-C2 | the member has 20 hours on 20 November | the member logs 4 hours on "Alpha" for 20 November | the day total is 24 hours | yes | ok |
| F3-T1-C3 | the member has 20 hours on 20 November | the member logs 5 hours on "Alpha" for 20 November | the member sees "Max 24 hours per day" and the day total stays 20 hours | yes | changed |

## Member cannot log hours on a closed project

| ID | Given | When | Then | Code | Review |
|----|-------|------|------|------|--------|
| F3-T1-C4 | the project "Beta" is closed | the member logs 2 hours on "Beta" for 20 November | the member sees "Project Beta is closed" | - | ok |

## Not covered

- Other wrong values for hours (0, negative, 2.33): unit level. The rule is one check of the value.

## Runs

| Time | Code state | Tests | Command | Result |
|------|------------|-------|---------|--------|
| 2026-11-24 14:05 | 3f9a1c22b7e0 | e2e | `npx playwright test e2e/hours` | 4 passed |
| 2026-11-24 13:58 | 3f9a1c22b7e0 | integration | `dotnet test tests/Api.Tests --filter F3-T1` | 6 passed |

## Changes

| Date | Case | Change | Why |
|------|------|--------|-----|
| 2026-11-24 | F3-T1-C3 | Added "the day total stays 20 hours" to Then. | The test also checks that no hours were saved. |
```
