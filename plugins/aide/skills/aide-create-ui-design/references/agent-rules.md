# Agent rules

Show this block to the user. Add it to the project instructions file only if the user says yes.
If the UI folder is not `aide-docs/design/ui/`, change the paths.

```markdown
## UI mockup rules (aide)

The UI mockups are in `aide-docs/design/ui/`. Open `aide-docs/design/ui/index.html` in a browser to see all screens and component sheets.

1. Before you build a screen, read `overview.md` in `aide-docs/design/ui/screens/<feature>/` and open the screen file.
2. Build the screen so it looks like the mockup, in each state and screen size.
3. Read the exact values (sizes, space, colors, type) from the component sheets in `aide-docs/design/ui/components/` and from `aide-docs/design/foundations.md`.
4. The mockup files are pictures made with HTML. Do not copy them into the product.
   Build the UI with the stack in `aide-docs/architecture/` and the tokens of `aide-docs/design/foundations.md`.
5. If the mockup and the feature spec differ, the feature spec wins. Tell the user.
6. Do not change the mockups, unless the user tells you to.
```
