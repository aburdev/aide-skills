# Existing code

Use these rules when the product already has UI code. The design system then describes the UI as it is.
Proposals for a better UI go in `improvements.md`, not in the design files.

## Input

1. If `aide-docs/design/codebase-scan.md` exists, read it first. It lists the platforms, the values (colors, fonts, sizes), the components and the screens that the scan found.
2. Check the scan in the code where it is not sure. Do not scan the whole code again.
3. If there is no scan, look at the UI code yourself: theme and style files, shared components, the main screens.
4. Ask the user for screenshots of the main screens of the product today. Ask them to save the screenshots in `aide-docs/design/references/current/`.
   Analyze them with `image-analysis.md`. They show the real look better than the code.
5. If the user also has mood board images for a new look, the images in `aide-docs/design/references/` are the mood board.
   Ask the user: describe the UI as it is, or move to the new look. A move to a new look is a proposal.

## What to write

1. Build the tokens from the values that the code uses today. Give each value a role name, as in `visual-foundations.md`.
2. If the code uses many values that are almost the same (for example 14 grays), the token is the value that most of the code uses.
   The other values are a proposal: "Use the tokens in place of the other values."
3. If you are not sure which value is the main one, write the token in "Check these".
4. Write the components that the product has today, with the states that the code has. A missing state is a proposal.
5. The design files stay tech-agnostic. Never name a framework, a library, a style file or a code name in them.
   Only the "Where" line of a proposal in `improvements.md` can name a folder or a file.
6. Do not describe a target look in the design files. A rule changes only when the user accepts a proposal.
7. "Conflicts" holds conflicts between the specs and the UI. Example: the spec has a role that has no screen.
