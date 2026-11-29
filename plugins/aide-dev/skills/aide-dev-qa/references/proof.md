# Proof

The "Runs" table of the test case file is the proof that the tests ran.
The engineer adds a row after each run. QA adds a row after each run that QA does.

## Code state

The code state is a short ID of the code in the work tree, with the changes that are not committed.
The same code gives the same ID. A change to any code file gives a new ID.
Files in `specs/`, `architecture/` and `design/` do not count, so a new row in "Runs" does not change the ID.

1. Get it with `bash <folder of this skill>/scripts/code-state.sh`.
2. If there is no `bash`, write "-" as the code state. A row with "-" is never valid proof.

## Valid proof

The proof for one kind of test (e2e or integration) is valid if all of these are true:

1. The newest row of this kind has the current code state.
2. The result has no failed tests and no skipped tests.
3. The command runs all tests of this ticket of this kind, not a smaller part.
   If the command filters the tests, check that the filter matches all of them.

If one of these is not true, the proof is not valid. Then run the tests, if you can.

## Add a row

1. Get the code state just before the run.
2. Time: date and time in the local time zone, for example "2026-11-24 14:05".
3. Tests: "e2e" or "integration". If one command runs both, write "e2e, integration".
4. Command: the exact command, so a human can run it again.
5. Result: the numbers from the test output, for example "4 passed" or "3 passed, 1 failed".
6. Put the newest row at the top. Keep max 5 rows. Delete the oldest row.
7. Never write a row for a run that you did not do.
8. If the file has no "Runs" section, add it above "Changes":

```markdown
## Runs

| Time | Code state | Tests | Command | Result |
|------|------------|-------|---------|--------|
```
