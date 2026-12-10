---
name: aide-create-ui-design
description: Design the screens of one feature as high-fidelity HTML mockups, and the visual sheets of the components they use, from the design system in aide-docs/design/ and the feature spec. The mockups show exactly how the UI will look, in each state and screen size, so a frontend engineer can build it. It checks each screen with a screenshot and fixes it. Use when the user says "design the screens", "UI design", "mockups", "design feature F3", or runs /aide-create-ui-design after aide-create-design-system. Works on one feature at a time. Optional PNG export.
license: Apache-2.0
metadata:
  author: Avram Burdev
  source: https://github.com/aburdev/aide-skills
---

# Create UI design

Design the screens of one feature, as a UI designer does.
The output is high-fidelity mockups: static HTML pages that show exactly how each screen looks, with real colors, fonts, spacing and content.
A frontend engineer opens them in a browser and builds the UI from them.

The mockups are pictures made with HTML. They are not production code.
They use only the tokens and the components of the design system.

The input is the design system in `aide-docs/design/`, the system spec and one feature spec. The output is in `aide-docs/design/ui/`:

1. `screens/<ID>-<name>/overview.md`: the screen list, the flow and what to review.
2. `screens/<ID>-<name>/<screen>.html`: one file per screen, with one frame per state and screen size.
3. `components/<component>.html`: one sheet per component, with all variants, sizes and states.
4. `tokens.css`, `components.css`, `sheet.css`, `sheet.js`: shared files for all mockups.
5. `index.html`: the gallery with links to all screens and component sheets.

Work on one feature per run. The user reviews and confirms each feature before the next one.
Never change the functional files (`aide-docs/specs/`) or the technical files (`aide-docs/architecture/`).

## Claude Code and Codex

This skill works in Claude Code and in Codex.

1. To ask closed questions, use the question tool you have: `AskUserQuestion` in Claude Code, `request_user_input` in Codex.
   If you have no question tool, ask in plain text with numbered options. Put the recommended option first.
   Then end your turn and wait for the answer. Do not pick an option for the user.
2. This file writes skill names in the Claude Code form, for example `/aide-create-spec`.
   In Codex, write `$` in place of `/`, for example `$aide-create-spec`.
   A plugin skill can show with the plugin name first, for example `/aide:aide-create-spec`. Use the name from the skill list of the tool.
3. The project instructions file is `CLAUDE.md` in Claude Code and `AGENTS.md` in Codex.
   If the project has both files, use both.
4. To look at an image file, use the tool you have: `Read` in Claude Code, `view_image` in Codex.
5. To check a screen, use a browser tool that can open a page and take a screenshot, for example the built-in browser in Claude Code.
   If you have no browser tool, use `scripts/export-png.sh` and look at the PNG files.

## Rules for all text you write

Read `references/writing-rules.md` before you write anything.
Apply it to every question, status update and to `overview.md`.
The text inside the mockups follows the "Content" section of `aide-docs/design/patterns.md`.

## Step 1: Find the input

1. Read `aide-docs/design/design-system.md`, `aide-docs/design/foundations.md`, `aide-docs/design/components.md` and `aide-docs/design/patterns.md`.
2. If there is no design system, tell the user to run `/aide-create-design-system` first. Stop.
3. If the design system has "Status: draft", tell the user in one line that later changes to it change the screens. Continue.
4. Read the system spec `aide-docs/specs/spec.md`.
5. If the user gives a feature ID (for example "F3"), use that feature.
   If not, suggest the first feature in the build order that has a feature spec and no folder in `aide-docs/design/ui/screens/`. Ask the user to confirm it.
6. Read the feature spec. If it does not exist, tell the user to run `/aide-create-feature <ID>` first. Stop.
7. Read the `overview.md` of the features that are already designed. Keep the same navigation, layout and components.
8. If the folder `aide-docs/design/ui/screens/<ID>-<name>/` already exists, ask the user: update it, or stop.

## Step 2: Plan the screens

1. Read `references/screen-rules.md` and `references/overview-template.md`.
2. Find the screens, the states, the screen sizes and the flow. Map each scenario to a screen state.
3. Write `overview.md` with "Status: plan".
4. Show the screen list in the chat, in max 10 lines. Ask the user to confirm it before you draw.

## Step 3: Set up the shared files

1. Read `references/mockup-code.md`.
2. If `aide-docs/design/ui/sheet.css` or `aide-docs/design/ui/sheet.js` does not exist, copy it from `assets/` in this skill.
3. If `aide-docs/design/ui/tokens.css` does not exist, or its tokens are not the same as in `foundations.md`, build it again from `foundations.md`.
4. If `aide-docs/design/ui/index.html` does not exist, copy `assets/index-template.html` and fill it in.

## Step 4: Make the component sheets

1. List the components that the screens need.
2. If a component already has a sheet in `aide-docs/design/ui/components/`, use it. Do not change it without a reason.
3. If not, add its classes to `components.css` and make its sheet from `assets/component-template.html`.
   Show all variants, sizes and states from `components.md`, in each theme of the design system.
4. If a screen needs a component that is not in `components.md`, make it with the tokens, and mark it "(proposed)" on its sheet.
   Add it to "Missing in the design system" in `overview.md`.
5. Check each new sheet as in step 6.

## Step 5: Draw the screens

1. Read `references/craft.md`.
2. Make one file per screen from `assets/screen-template.html`. Give it one frame per state and screen size, as in the plan.
3. Use the component classes from `components.css`. Put the layout of the screen in the `<style>` of its file, with tokens only.
4. Use real content from the specs: real names, numbers, dates and the exact messages from the scenarios. Never use lorem ipsum.
5. Draw one screen, check it (step 6), then draw the next one.

## Step 6: Check each screen

1. Read `references/visual-check.md`.
2. Open each frame, take a screenshot, look at it and fix the problems. Do max 3 rounds per screen.
3. If you cannot open or render the screens, tell the user. List the frames that you did not check in "Not checked" in `overview.md`.

## Step 7: Update the gallery

1. Add the feature, its screens and any new component sheets to `aide-docs/design/ui/index.html`.
2. Set "Status: draft" in `overview.md`. Fill in "Check these".

## Step 8: Tell the user

Do not describe each screen in the chat. Write only this, in max 12 lines:

1. The path of `overview.md` and of `aide-docs/design/ui/index.html`. Say: "Open `index.html` in a browser."
2. The number of screens, frames and new component sheets.
3. The items from "Check these", "Missing in the design system" and "Not checked".
4. Ask: "Open the screens and tell me what to change."

## Step 9: Apply changes

1. The user can ask for changes as many times as they want.
2. Apply each change to the right file. Check each changed screen again as in step 6.
3. If a change is a change of the design system (a token, a font, a component rule), tell the user.
   Change `aide-docs/design/foundations.md`, `aide-docs/design/components.md` or `aide-docs/design/patterns.md` only if the user says yes.
   Then update `tokens.css` or `components.css`, and check all screens that use the change.
4. Keep "Check these", "Missing in the design system" and "Not checked" up to date.
5. When the user confirms, set "Status: confirmed (<today's date>)" in `overview.md`.

## Step 10: Export PNG files

Do this only if the user asks for images, for example to add them to tickets.

1. Run `scripts/export-png.sh <screen file>` from the folder of this skill for each screen file.
   It writes one PNG per frame to `png/` in the feature folder.
2. The script needs Google Chrome, Chromium, Microsoft Edge or Brave. If it finds none, tell the user. Do not install a browser.
3. Tell the user that the PNG files are copies. The HTML files are the source.

## Step 11: Add the rules to the project

The engineers and the agents follow the mockups only if the project tells them to. Do this once per project, after the user confirms the first feature:

1. Look for the heading "UI mockup rules (aide)" in the project instructions file (`CLAUDE.md` or `AGENTS.md`).
2. If it is not there, read `references/agent-rules.md`. Show the block and ask the user to add it.
3. Add it only if the user says yes. Do not ask again in the same session.

## Step 12: Next step

Tell the user the next step in one line:

1. If this feature is confirmed: "Next: run `/aide-create-ui-design <next ID>`, or build the UI of this feature."
2. If not, ask the user to review it first.

## Language

1. Ask questions in the language the user writes in.
2. Write `overview.md` and the text in the mockups in English, unless the user or the specs use another language.
