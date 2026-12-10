# Check

Compare the test case files with the e2e test code. Show the user where they do not match.
Do not fix anything before the user says so.

## Step 1: Find the files

1. Use the test case files of the feature or ticket the user names. If the user names none, use all files in `aide-docs/specs/feature/*/tasks/tests/`, `aide-docs/architecture/tasks/tests/` and `aide-docs/design/tasks/tests/`.
2. Find the e2e test code. Start with the "Test code" line in each file.
   Then search the code, outside `aide-docs/specs/`, for the case IDs (for example "F3-T1-C").
3. If there is no e2e test code yet, tell the user in one line. Stop.

## Step 2: Compare

Look for these problems:

1. A case has no e2e test with its ID.
2. An e2e test has a case ID that is not in any file, or an e2e test of the feature has no case ID.
3. "Code" says "yes", but there is no test. Or "Code" says "-", but there is a test.
4. The test uses other values than the case, or checks less than "Then" says.
5. The test code changed after the last change of the test case file. Use the git history of both files.
6. A case has "Review: changed". The user did not check it yet.

## Step 3: Tell the user

1. Write max 15 lines. One line per problem: the case ID, the problem and the file.
2. Start with the problems that make a case untrue: 4 and 5 first, then 1 and 2, then the rest.
3. If there are no problems, write "The test code matches the test cases." Then list the cases with "Review: changed", if any.
4. Ask the user what to fix.

## Step 4: Fix

1. Fix only what the user asks.
2. If the test is right and the case is wrong, change the case with the change rules in `contract.md`.
3. If the case is right and the test is wrong, tell the user. The fix is in the test code.
   Change the test code only if the user asks for it.
