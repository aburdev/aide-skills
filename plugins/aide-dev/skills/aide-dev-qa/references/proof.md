# Proof

The test proof is the integration and e2e lines from the engineer reports. The task gives them.
`/aide-dev-implement` copies them from the newest engineer report of each role.
One line looks like this: "integration: `<command>` -> 6 passed. Code state: 3f9a1c22b7e0."

## Code state

The code state is a short ID of the code in the work tree, with the changes that are not committed.
The same code gives the same ID. A change to any code file gives a new ID.
Files in `aide-docs/specs/`, `aide-docs/architecture/` and `aide-docs/design/` do not count.

1. Get it with `bash <folder of this skill>/scripts/code-state.sh`.
2. If there is no `bash`, the code state is "-". Then no proof is valid.

## Valid proof

Check each role of the proof, and each kind of test of that role (integration, e2e).
The proof for one kind of test is valid if all of these are true:

1. The newest line of this kind has the current code state. A line with "-" is never valid.
2. The result has no failed tests and no skipped tests.
3. The command runs all tests of this ticket of this kind, not a smaller part.
   If the command filters the tests, check that the filter matches all of them.

If one of these is not true, the proof is not valid. Then run the tests, if you can.
If the task gives no line for a kind of test, there is no proof for it.

## Rules

1. Use only the lines from the task. Do not look for proof in files.
2. Do not change any file. Do not write a run or a result to a file.
3. Never trust a result that has no command or no code state.
