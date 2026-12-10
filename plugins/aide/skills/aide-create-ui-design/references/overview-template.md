# Overview template

The template for `aide-docs/design/ui/screens/<ID>-<name>/overview.md`. It is the file that the human reads first.

## Size limits

1. Max 50 lines.
2. Each section: max 8 bullets or table rows.
3. Delete a section if it has nothing to say. "Check these" and "Screens" are always present.

## Template

Copy the structure below. Replace the text in angle brackets.

```markdown
# <ID>: <Feature name>: UI design

Status: plan
Feature spec: <path of the feature spec>
Design system: aide-docs/design/design-system.md
Gallery: aide-docs/design/ui/index.html

<Max 2 sentences: what the screens let the user do.>

## Check these

- <Assumption or design decision the human must confirm. Say why it matters in a few words.>

## Missing in the design system

- <Component or token>: <why the screen needs it>. Proposed in `<file>`.

## Screens

| Screen | File | Frames | Scenarios |
|--------|------|--------|-----------|
| <Day view> | <day-view.html> | <filled (compact, expanded), empty, error> | <names of the scenarios it shows> |

## Components

<Comma-separated list of the components the screens use. Mark new sheets with "(new)".>

## Flow

1. <Screen> -> <action> -> <screen or frame>

## Not checked

- <Frame>: <why it was not checked visually>
```

## Rules for each section

1. Status: "plan" after step 2, "draft" after the screens are drawn, "confirmed (<date>)" after the user confirms.
2. Check these: List every "(assumed)" item and each design choice that the spec does not cover. Max 6 items.
   If there are none, write "Nothing assumed. All items came from the specs and the design system."
3. Screens: Each scenario of the feature with a visible result is in one row. If a scenario has no visible result, write it under "Check these".
4. Flow: Use the screen names of the table.
