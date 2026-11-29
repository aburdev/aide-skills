# Visual foundations

Use these rules to build the tokens in `foundations.md`.

## Units

1. Write all sizes as numbers in one unit for all platforms: 1 = 1 px on web, 1 pt on iOS, 1 dp on Android and desktop.
2. Write durations in milliseconds and colors in hex (`#RRGGBB`, or `#RRGGBBAA` with alpha).
3. Never write a unit of one technology (rem, em, sp, CSS variables).

## Token names

1. Use two levels:
   - Base tokens hold raw values, for example `blue.500` or `gray.100`.
   - Role tokens say what the value is for, for example `color.primary` or `color.text`.
2. Components and patterns use only role tokens.
3. Write names in lower case. Put a dot between groups and a hyphen inside a word: `color.on-primary`, `space.4`, `radius.md`.
4. Never name a role token by its look: `color.primary`, not `color.blue-button`.
5. Never change a token name after the first version, unless the user asks. Other files use the names.

## Color

1. Choose one primary hue and one neutral hue (gray, or gray with a little of the primary hue).
   Add max one accent hue. Add status hues: success (green), warning (amber), error (red), info (blue).
2. Give each hue a scale of 10 steps: 50, 100, 200 to 900. 50 is the lightest. The lightness steps are even.
3. Write the role tokens. Use this minimum set:
   - Surfaces: `color.background`, `color.surface`, `color.surface-raised`, `color.overlay`.
   - Text: `color.text`, `color.text-muted`, `color.text-disabled`, `color.on-primary`.
   - Lines: `color.border`, `color.border-strong`, `color.focus`.
   - Actions: `color.primary`, `color.primary-hover`, `color.primary-pressed`.
   - Status: `color.success`, `color.warning`, `color.error`, `color.info`,
     each with a `-surface` token for its background and an `on-` token for text on it.
4. Use about 60% neutral, 30% secondary surfaces and 10% primary and accent.
5. Use the primary color for actions, links and the selected state. Do not use it for decoration.
6. Use status colors only for status.
7. Dark theme:
   - Do not invert the light theme.
   - Use a dark gray for large surfaces, not pure black.
   - Show higher layers with a lighter surface, not with a stronger shadow.
   - Use lighter and less saturated steps of the primary hue.
   - Use an off-white for text, not pure white.
8. Give each role token a value for each theme.

## Typography

1. Use max 2 font families: one for text and, if needed, one for headings. Add a monospace family only for code or IDs.
2. For each family, write its name, its character (for example "geometric sans-serif") and a fallback.
   The fallback is the system font of the platform with the same character.
3. Prefer fonts with a free license, or the system font. If the license is not clear, write it in "Check these".
4. Body text size: 16 by default. 14 is allowed for dense tools on large screens. On phones, use 16 or 17.
5. Build the type scale with one ratio: 1.2 to 1.25 for apps, up to 1.333 for expressive products. Round to whole numbers.
6. Use these style roles, max 10: `type.display`, `type.title-lg`, `type.title-md`, `type.title-sm`,
   `type.body-lg`, `type.body`, `type.body-sm`, `type.label`, `type.caption`, and `type.code` if needed.
7. For each style, write: family, size, line height, weight, letter spacing (only if not 0).
8. Line height: 1.4 to 1.6 times the size for body text, 1.1 to 1.3 for headings. Round to a multiple of 4.
9. Use max 3 weights, for example 400, 600 and 700.
10. Use numbers with equal width (tabular figures) in tables and in values that change.
11. The text must grow to 200% with the user's text size setting.

## Spacing

1. Use a base unit of 4. Most steps are multiples of 8.
2. Use a scale of 8 to 12 steps, for example: 0, 4, 8, 12, 16, 24, 32, 40, 48, 64, 80.
   Name them `space.0`, `space.1`, `space.2`, and so on.
3. Space inside a component is smaller than the space between components.
4. Related items are closer than items that are not related.
5. Dense products use the small steps more. Calm products use the large steps more.

## Layout

1. Use width classes, not devices: compact (below 600), medium (600 to 1023), expanded (1024 and more).
2. For each class, write the columns, the outer margin and the space between columns.
   A common start: 4 columns, margin 16 (compact); 8 columns, margin 24 (medium); 12 columns, margin 32 (expanded).
3. Set a max width for content, for example 1280 for app screens and 720 for long text.
4. On phones, keep content out of the system areas (notch, status bar, home bar).

## Shape

1. Use 3 to 5 radius steps, for example: `radius.none` 0, `radius.sm` 4, `radius.md` 8, `radius.lg` 16, `radius.full` (pill).
2. Use the same radius for the same type of component.
3. A shape inside another shape has a smaller radius: inner radius = outer radius - space between them.
4. Small radius looks serious and technical. Large radius looks friendly.
5. Use border widths 1 for lines and 2 for focus.

## Elevation

1. Use 3 to 5 levels: `elevation.0` flat, `elevation.1` raised (cards), `elevation.2` floating (menus),
   `elevation.3` modal (dialogs).
2. For each level in the light theme, write the shadow: y offset, blur, color with alpha.
   For example: "y 2, blur 8, #0000001A".
3. In the dark theme, show the level with a lighter surface.
4. Use elevation only to show layers. A flat style uses borders in place of shadows.

## Motion

1. Use 3 durations: `motion.fast` 100 (small state changes), `motion.medium` 200 to 250 (expand, small moves),
   `motion.slow` 300 to 400 (panels, screen changes). Never more than 500 for UI.
2. Use 3 easing curves, written as cubic-bezier numbers:
   - `ease.standard` 0.2, 0, 0, 1: moves inside the screen.
   - `ease.enter` 0, 0, 0, 1: items that come in.
   - `ease.exit` 0.3, 0, 1, 1: items that go out.
3. Motion shows what changed and where it came from. Never use motion only for decoration.
4. If the user turns on reduced motion, replace moves with a fade or with no motion.

## Icons

1. Use one icon style: outline or filled, the same stroke width, the same corners.
2. Use sizes 16, 20, 24 (default) and 32.
3. Do not name an icon library. Describe the style.
4. An icon without a label is allowed only for well-known meanings: close, search, menu, back, more.

## Images and illustrations

Write this section only if the product shows photos or illustrations.
Describe the style, the aspect ratios, the radius and how text on an image stays readable.

## Size of the token set

1. Hues: max 7 (primary, neutral, accent, 4 status).
2. Role colors: 20 to 35.
3. Type styles: 7 to 10.
4. Space steps: 8 to 12.
5. Radius steps: 3 to 5. Elevation levels: 3 to 5.
