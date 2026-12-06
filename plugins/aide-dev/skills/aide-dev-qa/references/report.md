# Report

The report goes to `/aide-dev-implement`, or to the user. It must be short and exact.
Max 30 lines.

## Template

```markdown
# <Ticket ID>: QA report

Verdict: <pass, fail or not verified>
Code state: <ID>

## Scenarios

| Scenario | Tests | Result | Source |
|----------|-------|--------|--------|
| <scenario title, or criterion ID and text> | <case IDs and integration test names, or "none"> | <passed, failed, not run, or checked by hand> | <proof, run, or "-"> |

## Runs

- <role>, <e2e or integration>: `<command>` -> <result>. Code state: <ID>. <"run by QA" or "proof from the engineer">.

## Gaps

| ID | Kind | Scenario or case | Problem | Who fixes |
|----|------|------------------|---------|-----------|
| Q1 | <no test, failed, mismatch, skipped or not verified> | <title or case ID> | <max 20 words, with the first line of the error for "failed"> | <role, or "user" for "not verified"> |

## Problems

- <missing file, missing command, a thing you could not check>
```

## Rules

1. Verdict: use the rules in `qa-checks.md`.
2. Give the gaps IDs Q1, Q2, Q3. In a second QA of the same ticket, continue the numbers.
3. If there are no gaps, write "No gaps." in place of the table.
4. "not verified": say what is missing to run the tests, for example "needs a database". The user decides.
5. Never write a result that you did not see in a test output or in a valid line of the test proof.
6. "Runs": one line for each kind of test of each role. Write it only in the report, not in a file.
