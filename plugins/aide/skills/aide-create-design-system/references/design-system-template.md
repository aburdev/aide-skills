# Design system template

The template for `aide-docs/design/design-system.md`. It is the short file for the human.

## Size limits

1. Max 60 lines.
2. Each section: max 6 bullets or table rows. Each bullet: max 1 sentence (2 if really needed).
3. Delete a section if it has nothing to say. "Check these" and "Foundations" are always present.

## Template

Copy the structure below. Replace the text in angle brackets.

```markdown
# <Product name>: design system

Status: draft
System spec: <path of the system spec>
Images: <number> analyzed, see `references/analysis.md` (or "none")

<Max 2 sentences: the style direction and who it is for.>

## Check these

- <Assumption, image conflict or color change the human must confirm. Say why it matters in a few words.>

## Conflicts

- <Problem in a spec or in the architecture. Say the file and propose a change in one line.>

## Product needs

- Platforms: <for example web (all width classes) and phone app>
- Input: <touch, mouse, keyboard>
- Users: <who, how often, where>
- Density: <high, medium or low, and why>

## Principles

1. <Name>: <one rule that a designer can follow, specific to this product.>

## Personality

- Words: <max 3 words, for example calm, precise, warm>
- Is, is not: <for example "friendly, not childish">

## Foundations

| Area | Choice | Source |
|------|--------|--------|
| Color | <for example primary blue #2F6FEB on warm gray, light and dark theme> | <images 2, 5, 9> |
| Type | <families and body size> | <source> |
| Spacing | <base unit and density> | <source> |
| Shape | <radius and borders or shadows> | <source> |
| Motion | <character and durations> | <source> |
| Icons | <style> | <source> |

## Files

- `foundations.md`: all tokens.
- `components.md`: <number> components with states and rules.
- `patterns.md`: navigation, screen types, forms, feedback and content.
- `references/analysis.md`: notes on each image.
```

## Rules for each section

1. Check these: List every "(assumed)" item, each color changed for contrast and each image conflict that you decided. Max 6 items.
   If there are none, write "Nothing assumed. All items came from the specs, the images or the user."
2. Conflicts: Only real problems in the specs or the architecture. Never change those files.
3. Principles: 3 to 5 principles. Each one gives a rule, not a value word.
   Good: "Calm: one accent color per screen and no motion except feedback." Bad: "Simple and clean."
4. Foundations: One line per area. The details are in `foundations.md`.
   Source values: "images <numbers>", "best practice", "user", "brand" or "(assumed)".
5. Files: Delete the line of `analysis.md` if there are no images.
