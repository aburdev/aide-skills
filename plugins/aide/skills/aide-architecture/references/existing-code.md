# Existing code

Use these rules when the system already has code. The architecture then describes the code as it is.
Proposals for a better architecture go in `improvements.md`, not in the architecture files.

## Input

1. If `aide-docs/architecture/codebase-scan.md` exists, read it first. It lists the stack, the parts, the structure and the problems that the scan found.
2. Check the scan in the code where it is not sure. Do not scan the whole code again.
3. If there is no scan, look at the code yourself: the package and build files, the folder tree, the entry points, the data storage, the tests and the deploy files.
4. Read the existing docs: README, docs folder, decision records, API descriptions.

## Mode and questions

1. Still ask for the mode. The mode sets the questions and the style of the files. It does not change the facts.
2. Do not ask what the code answers: stack, frameworks, database, structure, tests.
3. Ask only what the code cannot show: hosting and environments, scale, availability, who runs the system, company rules.
4. Ask which parts the team wants to keep and which parts they are not happy with. Use the answer for the proposals.

## What to write

1. Describe the stack, the parts, the structure and the patterns that the code uses today.
2. Mark each decision that you take from the code "(found in code)". Do not mark it "(chosen by AI)".
3. If the code uses two patterns for the same thing, the rule is the pattern that most of the code uses.
   The other code is a proposal in `improvements.md`.
4. The reference slice in `code-structure.md` is an existing module that follows the rules best. Name it.
5. List in "Allowed libraries" the libraries that the code uses today.
   A library that the team wants to remove is a proposal.
6. Do not describe a target state in the architecture files. A rule changes only when the user accepts a proposal.
7. Write in "Check these" each rule that you found in only a part of the code.
8. "Conflicts" holds only conflicts between the functional files and the code.
   Example: the spec says "max 24 hours per day", the code allows any number.
