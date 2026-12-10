# Contract

The test case file is a contract between the user and the AI that writes the code.
The user reads the file. The AI keeps it true.

## Change rules

Use these rules each time the e2e tests of a ticket change.

1. Change the test case file first. Then change the test code.
2. New case: add a row with the next free ID and "Review: new".
3. Changed case: change the row, set "Review" to "changed" and add a row in "Changes".
4. Removed case: delete the row and add a row in "Changes". Never reuse the ID.
5. Write the reason in business words, so the user understands it without the code.
6. Never remove or weaken a case to make a test pass. A failing test means: fix the code.
7. Only the user sets "Review" to "ok".

## Block for the project instructions file

Ask the user before you add this block. Copy it as it is.
Add it to `CLAUDE.md` for Claude Code and to `AGENTS.md` for Codex. If the project has both files, add it to both.

```markdown
## E2E test cases (aide)

The files in `aide-docs/specs/feature/*/tasks/tests/`, `aide-docs/architecture/tasks/tests/` and `aide-docs/design/tasks/tests/` are the contract for e2e tests between the user and the AI.
The user reads them instead of the test code.

1. Before you write, change or remove an e2e test, use the `aide-dev-create-tests` skill.
2. Change the test case file first. Then change the test code.
3. Write one e2e test for each test case. Start the test name with the case ID.
4. Never remove or weaken a case to make a test pass.
5. Unit tests do not go in these files.
```
