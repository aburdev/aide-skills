# QA checks

QA checks integration tests and e2e tests. Unit tests are not part of QA.

## Coverage

1. Each scenario of the ticket has at least one integration test or one e2e test.
2. Each case of the test case file has an e2e test with the case ID in its name.
3. Each e2e test of the ticket has a case in the test case file.
4. The e2e test uses the values of the case and checks each result in "Then".
5. "Code" says "yes" only for a case that has a test.
6. A rule with a limit (a number) has a test at the limit and a test just over it.
7. A permission rule has a test for who can and a test for who cannot.
8. No test of the ticket is skipped or turned off.

Technical ticket: in place of the checks above, check that all integration and e2e tests of the roles pass (AC1),
that no test was removed or turned off, and that each other acceptance criterion is met.

## Gaps

A gap is a thing that stops the ticket from passing QA. Give each gap one kind:

- no test: a scenario has no integration or e2e test.
- failed: a test of the ticket fails.
- mismatch: a test does not match its case (values, "Then", ID).
- skipped: a test of the ticket is skipped or turned off.
- not met: an acceptance criterion of a technical ticket is not met.
- not verified: the tests could not run here, and there is no valid proof.

## Verdict

- pass: each scenario has a test, and all tests of the ticket pass (by a run or by valid proof).
- fail: there is a gap of the kind "no test", "failed", "mismatch", "skipped" or "not met".
- not verified: there is no "fail" gap, but some tests could not run and have no valid proof.
