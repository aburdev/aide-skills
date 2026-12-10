# Agent rules

Show this block to the user. Add it to the project instructions file only if the user says yes.
If the design folder is not `aide-docs/design/`, change the paths.

```markdown
## Design rules (aide)

The design system is in `aide-docs/design/`. Before you design or build a UI, read `design-system.md` and the files for your change:

- `foundations.md`: tokens for color, type, spacing, layout, shape, elevation, motion and icons.
- `components.md`: components, their variants, states and rules.
- `patterns.md`: navigation, screen types, forms, feedback, states and content.

1. Use only the tokens in `foundations.md`. Do not use a color, size, font or duration that is not a token.
2. Map the tokens to the platform (theme, variables or resources). Keep the token names.
3. Use the components in `components.md`, with all their states. Do not make a new component for a job that one already does.
4. Follow `patterns.md` for navigation, forms, feedback and text.
5. The images in `aide-docs/design/references/` are a mood board. Never use them in the product.
6. Do not change the design files, unless the user tells you to.
7. If a screen needs something that the design system does not have, stop. Tell the user what is missing. Wait for a decision.
```
