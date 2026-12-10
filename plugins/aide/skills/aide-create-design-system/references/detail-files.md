# Detail files

The detail files hold the tokens and rules that the designer and the AI agents follow.
`design-system.md` stays short for the human.

## Files

| File | When | Content |
|------|------|---------|
| `foundations.md` | Always | Color, type, spacing, layout, shape, elevation, motion, icons |
| `components.md` | Always | Rules and states of each component |
| `patterns.md` | Always | Navigation, screen types, forms, feedback, states, content |
| `references/analysis.md` | Only if there are images | Notes on each image, direction, conflicts |
| `improvements.md` | Only if the product has UI code | Proposals to improve the existing UI |

## Rules for all detail files

1. Write `foundations.md`, `components.md` and `patterns.md` in the folder of `design-system.md`.
   Write `analysis.md` in `references/` in that folder.
2. Size limits: `foundations.md` max 150 lines, `components.md` max 200 lines, `patterns.md` max 120 lines.
3. Use the same token names in all files. Components and patterns use only role tokens.
4. Do not repeat a fact in two files. Write it in one file. If another file needs it, write the file name.
5. Write rules as orders that a designer or an agent can follow: "Use one primary button per screen area."
6. Never name a framework, a library or code.
7. Delete a section if it has nothing to say.
8. The files have no "Status" line. The status of `design-system.md` is the status of all files.

## Template: foundations.md

````markdown
# <Product name>: foundations

Units: 1 = 1 px on web, 1 pt on iOS, 1 dp on Android and desktop. Durations in ms.
Themes: <light, dark>

## Color

### Palette

| Hue | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 |
|-----|----|-----|-----|-----|-----|-----|-----|-----|-----|-----|
| <blue> | <#hex> | ... |

### Roles

| Token | Light | Dark | Use |
|-------|-------|------|-----|
| `color.background` | <gray.50 #F8F8F7> | <gray.900 #121212> | <Page background> |

### Contrast checks

| Text | On | Light | Dark |
|------|----|-------|------|
| `color.text` | `color.surface` | <15.2:1> | <13.1:1> |

## Typography

| Token | Family | Character | Fallback |
|-------|--------|-----------|----------|
| `font.text` | <name> | <geometric sans-serif> | <system sans-serif> |

| Token | Font | Size | Line height | Weight | Use |
|-------|------|------|-------------|--------|-----|
| `type.body` | `font.text` | 16 | 24 | 400 | <Running text> |

## Spacing

| Token | Value | Use |
|-------|-------|-----|
| `space.4` | 16 | <Padding of cards> |

## Layout

| Width class | Width | Columns | Margin | Gutter |
|-------------|-------|---------|--------|--------|
| compact | below 600 | 4 | 16 | 16 |

Max content width: <1280 for screens, 720 for long text>

## Shape

| Token | Value | Use |
|-------|-------|-----|
| `radius.md` | 8 | <Buttons, fields, cards> |

## Elevation

| Token | Light | Dark | Use |
|-------|-------|------|-----|
| `elevation.1` | <y 1, blur 3, #0000001F> | <surface gray.800> | <Cards> |

## Motion

| Token | Value | Use |
|-------|-------|-----|
| `motion.fast` | 100 | <Hover, pressed, small state changes> |
| `ease.standard` | 0.2, 0, 0, 1 | <Moves inside the screen> |

Reduced motion: <rule>

## Icons

<Style, stroke width, sizes.>
````

Rules:
1. Palette: write only the hues that a role token uses.
2. Roles: write the base token and its hex in each cell, so a reader does not look it up.
3. Contrast checks: one row for each text role on each surface where it can be.

## Template: components.md

````markdown
# <Product name>: components

## Rules for all components

1. Use only role tokens.
2. States: <how each state looks, once for all components, for example
   "hover: overlay of color.text at 8%", "focus: ring 2 in color.focus, 2 outside", "disabled: color.text-disabled">.
3. Touch targets: <min size>.

## <Component name>

- Use: <when to use it, and when not.>
- Variants: <for example primary, secondary, text, destructive>
- Sizes: <for example sm 32, md 40, lg 48>
- Tokens: <role tokens it uses>
- States: <the states it has, and only what differs from the rules for all components>
- Rules: <1 to 3 rules, for example "Max one primary button per screen area.">
- Features: <feature IDs that need it>
````

Rules:
1. One section for each component from the base set and from the features. Max 25 components.
2. Max 8 lines per component.
3. Describe behavior and look with tokens. Do not draw and do not write code.

## Template: patterns.md

````markdown
# <Product name>: patterns

## Navigation

- Main destinations: <list, from the main flows and the roles>
- <Width class or platform>: <pattern, for example "compact: bottom bar; expanded: side bar">
- <Rule for back and for the current place>

## Screen types

| Screen type | Features | Rules |
|-------------|----------|-------|
| List | <F3, F4> | <for example "search at the top, 20 items per page, empty state with the main action"> |

## Forms

- <Rules for labels, required fields, checks and errors.>

## Feedback

| Event | Pattern | Example from the specs |
|-------|---------|------------------------|
| Field error | <Inline message under the field> | <"Max 24 hours per day" (F3)> |

## States

- Empty: <rule>
- Loading: <rule>
- Error: <rule>

## Content

- Voice: <max 3 words>
- <Rules for case, button labels, numbers, dates.>

## Platform differences

| Topic | <Platform 1> | <Platform 2> |
|-------|--------------|--------------|
| <Back> | <...> | <...> |
````

Rules:
1. Screen types and feedback name the features that need them.
2. Feedback takes its examples from the messages in the scenarios.
3. Write "Platform differences" only if the product has more than one platform.

## Template: references/analysis.md

````markdown
# Mood board analysis

Images: <number> analyzed, <number> used, <number> not used.

<Max 2 sentences: the style direction.>

## Shared traits

| Trait | Images | Decision |
|-------|--------|----------|
| <Light theme, warm gray> | <1, 2, 5, 9> | <Used> |

## Conflicts

| Conflict | Side A | Side B | Decision |
|----------|--------|--------|----------|
| <Sharp or round corners> | <3, 7> | <4, 8, 11> | <Round, radius 8 (user)> |

## Images

### <number>. <file name>

- Kind: <web page, expanded>
- Colors: <#hex (approx.) for background, action, text; light or dark; muted or bright>
- Type: <character, sizes, weights>
- Shape and density: <corners, shadows or borders, empty space>
- Mood: <max 3 words>
- Used for: <color, type> (or "Not used: <reason>")
````

Rules:
1. Give each image a number in file name order. Other files use the numbers.
2. Max 6 lines per image.
