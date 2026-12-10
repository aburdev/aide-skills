# Existing code

Use these rules when the system already has code and `aide-docs/specs/codebase-scan.md` exists.
The skill `/aide-adopt-codebase` writes the scan. It lists what the system does today, in business words.

## Input

1. Use the scan in place of the brief. Do not ask for a brief.
2. Use only the scan in `aide-docs/specs/`. Do not read `aide-docs/architecture/codebase-scan.md` or `aide-docs/design/codebase-scan.md`.
3. Do not read the code again. The scan already has what the spec needs.

## Questions

1. Ask only what the scan cannot answer: the goal, the users' goals, what is out of scope, the quality needs with a number.
2. Use the plans in "Plans of the user" of the scan. If there are none, ask the user which changes or new features they plan next. Add them to the spec.
3. Ask max 5 questions, as in step 2 of `SKILL.md`.

## What to write

1. Describe the system as it is today, plus the changes the user plans next.
2. Use the business words of the scan. Do not copy technical words, paths or names of code into the spec.
3. Each feature that the code already has gets the status "built".
   Each new feature gets the status "todo".
4. If the code has only a part of a feature, give it the status "built". Write the missing part in "Check these".
5. If the scan is not sure about a feature (for example the code looks unused), write it in "Check these".
   Ask the user if the feature is still needed.
6. Gaps from the scan (half-built features, rules that the code does not check) go in "Check these" or "Open questions".
7. Keep the size limits of the template. A large system has more features, not longer text.
