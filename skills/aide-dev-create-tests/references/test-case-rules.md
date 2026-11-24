# Test case rules

Use these rules to write the e2e test cases of one ticket.

## What a test case is

1. A test case is one e2e test: the system from the outside, as a role uses it.
2. It has a start state (Given), one action (When) and a result that the role can see (Then).
3. It uses real values: numbers, dates, names of things. A tester can run it by hand from the row alone.
4. It does not depend on another test case. Each case sets its own start state.
5. The AI that writes the code writes one e2e test for each test case.

## E2e only

1. Test what a role does and sees: a page, a message, a list, a file, an email, a status.
2. Do not check inside the system: no database rows, no function calls, no logs, no status codes.
3. Do not write cases for one calculation, one format check or one function. These are unit tests.
   If a rule needs many data values, write e2e cases for the limits only. List the rest in "Not covered".
4. Do not describe clicks and fields, unless the ticket is about the UI and the name matters.
   Good: "the member logs 8 hours on "Alpha" for 20 November".
   Bad: "the member types 8 in the hours field and clicks Save".

## What to cover

1. Each scenario of the ticket has at least one test case. Use the scenario title as the heading.
2. Each test case belongs to exactly one scenario of the ticket.
3. If a rule has a number (a limit), add a case at the limit and a case just over it.
   Example: max 24 hours. One case gets to exactly 24. One case tries 24.25.
4. If a permission rule matters, add a case for who can and a case for who cannot.
5. Do not add a case that tests the same thing again with other values.
6. Do not add a case for something that cannot really happen.

## How many

1. Usually 1 to 3 test cases per scenario.
2. Max 15 test cases per ticket. E2e tests are slow. Fewer good cases are better.
3. If you need more than 15, most of them are unit tests. Keep the limits and list the rest in "Not covered".

## Words

1. Use the words of the ticket and the feature spec. One word for one meaning.
2. Name each person by their role: "the admin", "the member". No names like "Anna".
3. Write each cell as short as possible. Max 20 words per cell.
4. Leave out the role in "When" and "Then" if it is the same as in the scenario title. Keep it if it is not clear.
5. If "Given" has two or more facts, join them with "and". If there is no start state, write "-".
6. If "Then" has two or more results, join them with "and". Each result is something the role can see.

## IDs

1. Give each test case an ID: `<ticket ID>-C1`, `<ticket ID>-C2`. Example: `F3-T1-C1`.
2. Number the cases in the order of the file.
3. Never change or reuse an ID, also after a case is removed. A new case gets the next free number.
