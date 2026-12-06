# Report

The report goes to `/aide-dev-implement`, or to the user. It must be short and exact.
Max 30 lines. Max 15 findings. If there are more, keep the most severe ones and write the number of the others.

## Template

```markdown
# <Ticket ID>: review report

Verdict: <pass or fix>
Change: <base commit, or "changes that are not committed">, <number> files
Roles: <roles of the change>

## Findings

| ID | Severity | Role | Where | Problem | Rule | Fix |
|----|----------|------|-------|---------|------|-----|
| R1 | <blocker, major or minor> | <role> | `<path>:<line>` | <what is wrong> | <file or skill, or the scenario title or criterion ID> | <what to change> |

## Problems

- <missing file, missing skill, or a thing you could not check>
```

## Rules

1. Verdict: "fix" if there is a blocker or a major finding. Else "pass".
2. Give the findings IDs R1, R2, R3 in the order of severity. In a second review, continue the numbers.
3. Where: the file and the line. If the problem is a missing thing, give the file or the folder where it must be.
4. Problem: max 20 words. The fix: max 20 words.
5. If there are no findings, write "No findings." in place of the table.
6. In a second review of the same ticket, check the fixes of the old findings first.
   Add a line under the table for each old finding: "<ID>: fixed" or "<ID>: not fixed, <why>".
