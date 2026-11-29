# Runs

The "Runs" table is the proof that the tests of the ticket ran on the current code.
A reviewer or a QA agent reads it. If the proof is valid, they do not run the tests again.

## Code state

The code state is a short ID of the code in the work tree, with the changes that are not committed.
The same code gives the same ID. A change to any code file gives a new ID.
Files in `specs/`, `architecture/` and `design/` do not count, so a change to this file does not change the ID.

1. Get it with `bash <folder of this skill>/scripts/code-state.sh`.
2. If there is no `bash`, write "-" as the code state. A row with "-" is never valid proof, so QA runs the tests again.

## Add a row

1. Add a row each time you run the e2e or integration tests of the ticket, after the run.
2. Get the code state just before the run. If you change code during the run, get it again and run again.
3. Time: date and time in the local time zone, for example "2026-11-24 14:05".
4. Tests: "e2e" or "integration". If one command runs both, write "e2e, integration".
5. Command: the exact command, so a human can run it again.
6. Result: the numbers from the test output, for example "4 passed" or "3 passed, 1 failed".
   If tests were skipped, write the number, for example "3 passed, 1 skipped".
7. Put the newest row at the top. Keep max 5 rows. Delete the oldest row.
8. Do not write a row for a run that you did not do. Do not copy a result from another run.

## Check the proof

The proof is valid for the current code if all of these are true:

1. The newest row of each kind of test (e2e, integration) has the current code state.
2. The result has no failed tests and no skipped tests of the ticket.
3. The command runs the tests of this ticket (all case IDs of the file), not a smaller part.
