# Platform rules

Describe how the product behaves on each platform. Never name a technology.

## Input

Touch:
1. Targets are min 44 x 44. Use 48 x 48 if the product runs on Android.
2. Keep min 8 between two targets.
3. There is no hover. Never put information or actions only on hover.
4. A gesture (swipe, long press) is only a shortcut. Each gesture action also has a visible control.

Mouse:
1. Targets are min 24 x 24. Use 32 to 40 for normal controls.
2. Use hover states and tooltips. A tooltip never holds information that the user must have.
3. A right-click menu is only a shortcut.

Keyboard:
1. The user can reach and use each action with the keyboard.
2. Each focused element shows a visible focus ring.
3. The focus order follows the reading order.
4. Enter sends a form. Escape closes a dialog or a menu.
5. Tools for expert users get shortcuts for frequent actions.

## Web

1. The layout works in all width classes, from compact to expanded.
2. Navigation: a side bar or a top bar on expanded screens. On compact screens, a menu or a bottom bar.
3. A link goes to another place. A button does an action. Do not mix them.
4. Each main screen has its own address. The user can share it, and the browser back works.
5. Hover exists only with a mouse. The design also works without hover.

## Mobile

1. Navigation: a bottom bar with 3 to 5 main destinations. Details open on top and have a back action.
2. Put the main actions in the lower half of the screen, where the thumb reaches.
3. The keyboard covers the lower part of the screen. Keep the field with the focus visible.
4. Design the states for no network and slow network.
5. The text follows the text size of the system.

iOS conventions:
1. The back action is at the top left, with a label. A swipe from the left edge also goes back.
2. Titles can be large at the top of a screen and get smaller on scroll.
3. Choices and confirmations often open from the bottom (action sheet).

Android conventions:
1. The system back (button or gesture) goes back. Do not add a second back rule that is different.
2. Short messages show at the bottom of the screen (snackbar), often with one action such as "Undo".
3. One main create action can float above the content.

One design for iOS and Android:
1. Share the tokens, the components and the main patterns.
2. Let the system controls follow each platform: date pickers, switches, alerts, back.
3. Write the differences in `patterns.md`, section "Platform differences".

## Desktop apps

1. The user can change the window size. Use the width classes.
2. Dense layouts are allowed.
3. Support multi-select with Shift and Ctrl (Cmd on macOS), right-click menus and shortcuts.
4. Drag and drop always has a second way, for example a menu action.
5. Follow the conventions of each operating system for window controls and the order of dialog buttons.

## Several platforms

1. Use one token set for all platforms.
2. The font can be the system font of each platform, if the user agrees.
3. Write the differences only in `patterns.md`, section "Platform differences".
