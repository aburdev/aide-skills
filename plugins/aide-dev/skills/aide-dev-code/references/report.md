# Report

The report goes to `/aide-dev-implement`, or to the user. It must be short and exact.
Max 30 lines. Delete a section if it has nothing to say, except "Status", "Changed" and "Tests".

## Template

```markdown
# <Ticket ID>: engineer report (<role>)

Status: <done, blocked or partial>

## Changed

- <path>: <what changed, max 10 words>

## Scenarios

- <scenario title, or criterion ID>: <done, partial or not in this role>

## Tests

- <unit, integration or e2e>: `<command>` -> <result, for example "12 passed">. Code state: <ID or "-">.
- <kind>: not run. Reason: <why>.

## Assumptions

- <small detail you guessed, and your guess>

## Questions

- <question that changes the code>. Options: <A>, <B>. Recommended: <A>.

## Needs

- <role>: <change that the other role must make, and why>

## Rule breaks

- <rule and its file>: <why the ticket needs to break it>

## Problems

- <missing skill, missing file, tool that does not work>

## Findings

- <finding ID>: <fixed, or not fixed and why>
```

## Rules

1. Status:
   - "done": all scenarios of the role work and the tests pass.
   - "partial": some work is done, and some waits for "Needs" or "Questions".
   - "blocked": you could not start or continue. Say why under "Questions", "Rule breaks" or "Problems".
2. Changed: list each changed file once. Group many files in one folder as "<folder>/ (<number> files)".
3. Tests: write each command that you ran, with the result from the output. Never write a result that you did not see.
   - The integration and e2e lines are the test proof for QA. If QA finds valid proof, it does not run these tests again.
   - Each integration and e2e line has the code state from just before the run. A line with "-" is never valid proof.
   - The result has the numbers from the output, with failed and skipped tests, for example "3 passed, 1 skipped".
   - Write the lines in the order of the runs. The newest line of each kind is the last one.
4. Findings: only when the task gave findings to fix.
