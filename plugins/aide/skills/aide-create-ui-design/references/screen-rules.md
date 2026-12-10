# Screen rules

Use these rules to plan the screens of one feature.

## Find the screens

1. Read the scenarios of the feature spec. Each "When" is a user action. Each "Then" is something the user sees.
2. Group the scenarios by the place where the user does the action. Each place is a screen, a dialog or a panel.
3. Use the screen types of `aide-docs/design/patterns.md`: list, detail, form, dashboard, wizard, search results, settings, sign in, first use.
4. A dialog or a panel that opens on top of a screen gets its own file. Show the screen behind it, dimmed.
5. A feature has 1 to 8 screens. If it needs more, the feature is too big. Tell the user.
6. Reuse the screens of other features if the feature only adds something to them.
   Draw the screen again in this feature folder, with the new part. Write the reason in `overview.md`.

## Find the states

1. Give each screen the states that the scenarios need, for example: filled, empty, loading, error, success message, validation error.
2. Each scenario with a visible result is one state, or a part of one state. Write the scenario name next to it in `overview.md`.
3. Add the states from the "States" section of `aide-docs/design/patterns.md` that the screen needs, even if no scenario names them. For example, a list always has an empty state.
4. All states of one screen show the same data, so the reader can compare them.

## Screen sizes

Use the platforms from "Product needs" in `aide-docs/design/design-system.md`.

| Platform | Frame | Size |
|----------|-------|------|
| Phone | compact | 390 x 844 |
| Tablet, or web at medium width | medium | 834 x 1194 |
| Web or desktop at expanded width | expanded | 1440 x 900 |
| Desktop app window | expanded | 1280 x 800 |

1. The main state of each screen: one frame for each screen size that the product supports.
2. The other states: one frame, at the main screen size of the product.
3. If the content is longer than the screen, make the frame taller and set the screen height as the fold line.
4. Max 8 frames per screen file.

## Flow

1. Write the flow in `overview.md`: from which screen to which screen, with the action between them.
2. Each action in a frame leads to another frame or screen in the flow, or it is outside the feature.
   If it is outside the feature, write which feature does it.

## What not to design

1. Do not design screens that are "Out" in the feature spec.
2. Do not add features that the spec does not have, for example a search that no scenario needs.
3. If the spec is not clear about a screen, choose, mark it "(assumed)" and add it to "Check these".
