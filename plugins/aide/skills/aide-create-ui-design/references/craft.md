# Craft

Rules for a design that looks finished and professional. Follow the design system first. These rules fill the gaps.

## Order of work

1. Set the layout first: the regions of the screen, the grid and the margins.
2. Then place the content in order of importance.
3. Then add the details: icons, dividers, small labels.
4. Look at the screen as a whole before you fix small things.

## Hierarchy

1. Each screen has one clear focus: the title and the main action are the first things the eye sees.
2. Use max 3 levels of emphasis on one screen: primary, secondary, quiet.
3. Show importance with size, weight, color and space. Do not use all of them at the same time.
4. Each screen area has max one primary button.

## Alignment

1. Put elements on a few vertical lines. Each new left edge must have a reason.
2. Align text to the start. Do not center long text or forms.
3. Align numbers to the end in tables and lists, with equal-width numbers.
4. Align icons to the center line of their text.
5. The outer margins are the same on all screens of the same size.

## Space

1. Use only the space tokens.
2. The space between groups is at least 2 steps bigger than the space inside a group.
3. The same type of container always has the same padding.
4. Empty space is part of the design. Do not fill it with decoration.

## Color

1. Start from neutral surfaces and text. Add the primary color only for actions, links and the selected state.
2. Use status colors only for status.
3. Use max one strong color area on a screen.

## Type

1. Use max 4 type styles on one screen.
2. Most text uses the body style.
3. Use upper case only for short labels, if the design system allows it.
4. Keep lines between 45 and 75 characters.

## Content

1. Use real content from the specs: names, numbers, dates, units and the exact messages of the scenarios.
2. Use realistic values that fit together. A total is the sum of its rows. Dates are in order.
3. Show one long value, for example a long name, to show how the layout handles it (wrap or cut with an ellipsis).
4. Write numbers, dates and times in the format of the users.
5. If a fact is not known, use a clear placeholder in brackets, for example "[Company name]".

## States

1. Empty: a short title, one sentence that says why it is empty, and the main action. No large illustration, unless the design system has one.
2. Loading: skeleton blocks in the shape of the content. Use a spinner only for small areas.
3. Error: say what happened and what the user can do. Keep the rest of the screen usable if possible.
4. Validation: the message is next to the field. The field shows the error state.

## Phone screens

1. Put the main actions in the lower half of the screen.
2. Keep the system areas empty: 47 at the top and 34 at the bottom. Do not draw a fake status bar.
3. Targets are min 44 x 44 (48 x 48 on Android).
4. Use the navigation pattern of `aide-docs/design/patterns.md` for phones.

## Consistency

1. The navigation, the top bar and the main actions are in the same place on all screens.
2. Use the same component for the same job on all screens.
3. A new screen looks like it belongs to the screens of the other features.

## Do not

1. No decoration that has no meaning: gradient backgrounds, shapes, blobs, glow, glass effects.
   Use them only if the design system asks for them.
2. No emoji as icons.
3. No cards with a colored line on one side, unless the design system has them.
4. Do not put everything in cards. Use space and dividers for simple groups.
5. Do not center everything.
6. No charts with fake or random data. A chart shows the data of the specs, with labels and axes.
7. No lorem ipsum and no generic text such as "Welcome back!" without a reason.
