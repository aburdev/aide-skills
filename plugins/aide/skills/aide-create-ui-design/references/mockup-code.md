# Mockup code

The mockups are plain HTML and CSS files. A browser opens them from the disk, with no server and no build step.
They are pictures of the UI, not production code. Keep the code simple, so an engineer can read the values.

## Files

```
aide-docs/design/ui/
  index.html                 gallery: links to all screens and component sheets
  tokens.css                 the tokens of foundations.md as CSS custom properties
  components.css             one block of classes per component
  sheet.css                  the look of the mockup pages (copied from assets/, not part of the design)
  sheet.js                   frame sizes, fold line, theme switch, one-frame view (copied from assets/)
  components/
    button.html              one sheet per component
  screens/
    F3-log-daily-hours/
      overview.md
      day-view.html          one file per screen
      png/                   only after a PNG export
```

## tokens.css

1. Build it only from `aide-docs/design/foundations.md`. Write this first line: `/* Built from aide-docs/design/foundations.md. Do not edit by hand. */`
2. Change each token name to a custom property: replace each dot with a hyphen and add `--`.
   `color.on-primary` -> `--color-on-primary`, `space.4` -> `--space-4`, `radius.md` -> `--radius-md`.
3. Sizes get `px`: 1 in `foundations.md` is 1px in the mockup.
4. Type styles get one property per value: `--type-body-size`, `--type-body-line`, `--type-body-weight`, `--type-body-family`.
   Also write one class per style, for example `.t-body { font: var(--type-body-weight) var(--type-body-size)/var(--type-body-line) var(--type-body-family); }`.
5. Shadows: `--elevation-1: 0 1px 3px #0000001F;`. Easing: `--ease-standard: cubic-bezier(0.2, 0, 0, 1);`. Durations get `ms`.
6. Put the light theme on `:root`. Put the dark theme on `[data-theme="dark"]`, with only the role colors that change.
7. If a font is a Google font, load it with one `@import` at the top. If not, use the fallback from `foundations.md`.

## components.css

1. Use one block per component, with a comment that names it: `/* Button: aide-docs/design/components.md */`.
2. Class names: `.c-<component>`, variants `.c-<component>--<variant>`, parts `.c-<component>__<part>`.
   Example: `.c-button`, `.c-button--primary`, `.c-button__icon`.
3. Each state has a real selector and a class, so a sheet can show the state without the mouse:
   `.c-button:hover, .c-button.is-hover { ... }`.
   State classes: `.is-hover`, `.is-pressed`, `.is-focus`, `.is-disabled`, `.is-loading`, `.is-error`, `.is-selected`.
4. Use only `var(--...)` for colors, sizes, radius, type, shadows and motion.
   Only `0`, `1px` borders, `100%`, `auto` and layout values (flex, grid) can be written as they are.
5. A component never sets its own outer margin. The screen sets the space between components.

## Screen files

1. Copy `assets/screen-template.html`. Keep the `<head>` lines and the paths to the shared files.
2. Write each frame as `<figure class="frame" id="<screen>-<state>-<size>" data-w="<width>" data-h="<height>">`, on one line.
   Add `data-fold="<screen height>"` if the frame is taller than the screen. The export script reads these attributes.
3. Inside the frame, the `<div class="screen">` is the screen. Everything outside it is the mockup page, not the design.
4. Put the layout of the screen in the `<style>` of the file. Use `.s-<name>` classes and tokens only.
5. Write the frame label in the `<figcaption>`: the state, then the size, for example "<b>Empty</b> compact 390 x 844".
6. Write the notes for the engineer in `<aside class="sheet-notes">`: the components, the behavior that a picture cannot show
   (what happens on click, what animates, what scrolls), and the scenario names.
7. If the design system has a dark theme, add `data-themes="light dark"` to the `<html>` tag. The theme switch then shows on the page.

## Component sheets

1. Copy `assets/component-template.html`.
2. Show a table: one row per variant, one column per state. Then one row per size.
3. Under it, write a spec table: size, padding, radius, type style, and the tokens of each state.
4. Write the rules from `components.md` in short notes.

## HTML rules

1. Use real elements: `<button>`, `<a href>`, `<input>` with `<label>`, `<nav>`, `<main>`, `<h1>` to `<h3>`.
2. Icons are inline SVG with `stroke="currentColor"` or `fill="currentColor"`, 24 x 24 view box, in the icon style of `foundations.md`.
   Icon-only buttons have `aria-label`.
3. No libraries, no frameworks and no files from the internet. The only exception is a Google font in `tokens.css`.
4. No JavaScript in the screen files. `sheet.js` is the only script.
5. Images: use a file from the user in `aide-docs/design/ui/images/`, or a plain placeholder box with a label, for example "Photo of the product".
6. Paths are relative, so the files open from the disk and from git.
