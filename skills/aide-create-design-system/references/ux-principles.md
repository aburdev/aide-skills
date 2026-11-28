# UX principles

Use these rules to find the UI needs and to write the components and the patterns.

## Read the UI needs from the specs

The specs say what users do. They do not describe screens. Find the UI needs with this table.

| Spec part | UI need |
|-----------|---------|
| Users and roles | The navigation for each role. The first screen of each role. |
| Main flows | The main navigation items. The main action of each flow. A flow with steps needs a wizard or a stepper. |
| Scope "Out" | What you do not design. |
| Data objects | List screens and detail screens. A create and edit form for each object that users change. |
| Data fields | The input type of each field (see "Input types"). |
| Feature rules and limits | Validation messages, helper text and disabled states. |
| Scenarios "Then ... sees the message" | The feedback type: inline message, toast or dialog. |
| Scenarios with delete, close or cancel | A destructive action with a confirmation or an undo. |
| Quality needs with many records | Search, filters, sort, pagination and loading states. |
| Other systems, import, export | File actions and progress. |

Density:

1. Expert users who work in the product every day, with many records: high density.
2. Occasional users, or users on a phone: low density and more guidance.

## Screen types

Use these names in `patterns.md`: list, detail, form, dashboard, wizard, search results, settings, sign in, first use.
Give each feature the screen types it needs.

## Input types

| Data | Input |
|------|-------|
| Short text | Text input |
| Long text | Text area |
| Number, amount, number with a unit | Number input, with the unit next to the value |
| Date or time | Date picker or time picker. Allow typing on devices with a keyboard. |
| Yes or no, with immediate effect | Switch |
| Yes or no, saved with a form | Checkbox |
| One choice from 2 to 5 options | Radio group or segmented control |
| One choice from more than 5 options | Select. Add search above 15 options. |
| Several choices | Checkbox group, or a multi-select with chips |
| File | File upload with drag and drop on pointer devices |

## Base component set

Every product gets these components:
button, icon button, link, text input, text area, select, checkbox, radio, switch,
inline message, toast, dialog, navigation, top bar, list item, card, tabs, menu, badge,
progress (spinner, progress bar, skeleton), empty state.

Add the components that the features need, for example: table, date picker, file upload,
search field, filter chips, pagination, stepper, chart, avatar, tooltip.
Do not add a component that no feature needs.

## Principles

1. Hierarchy: each screen area has max one primary action. The most important content is first and largest.
2. Consistency: the same thing looks and works the same everywhere. Use one component for one job.
3. Feedback: each action shows a response at once. An action longer than 1 second shows progress.
4. Error prevention: use good defaults and limits. Prefer undo for actions that can be reversed.
   Ask for a confirmation only when the action cannot be reversed.
5. Recognition: show the options, the labels and the recent items. Do not make users remember them.
6. Familiar patterns: use the patterns that users know from their platform. Do not invent new controls.
7. Progressive disclosure: show the common options first. Put advanced options behind one step.
8. Grouping: put related items close together. Separate groups with space, not with many lines.
9. One task: each screen has one main task. Split long forms into sections or steps.
10. Target size: make frequent and important targets large and easy to reach.
11. Few choices: if a menu or a form has more than 7 options, group them.
12. Readable text: lines of 45 to 75 characters. Align text to the start of the line.

## Forms

1. Use one column.
2. Put each label above its field. A placeholder is not a label.
3. Mark the required fields or the optional fields, the same way in the whole product.
4. Check a field when the user leaves it, not on each key.
5. Show each error next to its field. Say what is wrong and how to fix it.
6. Keep the user's input after an error.
7. Write the action on the button: "Save hours", not "Submit".

## Navigation

1. The user always sees where they are and how to go back.
2. Use max 5 main destinations on a phone and max 7 on a larger screen.
3. Keep the navigation in the same place on every screen.
4. The main navigation can be different for each role. The pattern stays the same.

## States

Each screen and each component that shows data has these states:
empty, loading, error, partial data, full data.
The empty state says why it is empty and gives the main action.

## Content

1. Use the words of the users and the spec. Use the same word for the same thing.
2. Start button labels with a verb.
3. Use sentence case in titles, labels and buttons.
4. Error messages say what happened and what to do. They never blame the user.
5. Show numbers, dates and times in the format of the user's language and region.
