# Accessibility

The target is WCAG 2.2, level AA. These rules are part of the design system, not an extra.

## Contrast

1. Normal text: min 4.5:1 against its background.
2. Large text (24 and more, or 19 and more in bold): min 3:1.
3. Parts that users must see to use a control: min 3:1.
   This is for field borders, focus rings, icons with a meaning and chart lines.
4. Check each text role on each surface role where it can be, in each theme.
   Write the results in `foundations.md`, table "Contrast checks".
5. Compute the ratio. Do not guess it:
   - For each color channel c (0 to 1): if c <= 0.04045, c = c / 12.92, else c = ((c + 0.055) / 1.055) ^ 2.4.
   - Luminance L = 0.2126 R + 0.7152 G + 0.0722 B.
   - Ratio = (L of the lighter color + 0.05) / (L of the darker color + 0.05).
6. If a pair fails, change the lightness of one color. Keep its hue.
7. Disabled controls do not need the contrast. Never put important information only in a disabled control.

## Color is not the only signal

1. Errors, warnings and success show an icon or text, not only a color.
2. Links in running text are underlined, or have another visible mark.
3. Colors that users must tell apart differ in lightness, not only in hue.
4. Prefer blue and orange to red and green for pairs that must be told apart.

## Focus and targets

1. Each interactive element shows a visible focus ring: width min 2, contrast min 3:1. Never remove it.
2. Targets are min 24 x 24. On touch, use the sizes in `platform-rules.md`.

## Text and layout

1. The text grows to 200% without lost content or actions.
2. On web, the layout works at a width of 320 without scrolling to the side.
3. The reading order is the same as the visual order.
4. Each screen has one main title. The headings show the structure.

## Motion

1. Respect the reduced motion setting of the user.
2. Nothing flashes more than 3 times per second.
3. Content that moves by itself longer than 5 seconds has a pause control.

## Controls and forms

1. Each interactive element has a name. An icon-only button has a text label for screen readers.
2. Each field has a visible label.
3. Error messages are text, next to the field. Screen readers announce them.
4. A time limit gives a warning and a way to get more time.
5. Never put information or actions only on hover.
