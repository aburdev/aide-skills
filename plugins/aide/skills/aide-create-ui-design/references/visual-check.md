# Visual check

Look at each frame as a designer before you show it to the user.

## Open a frame

Use the first way that works:

1. A browser tool: open the screen file. Add `?frame=<frame id>` to see one frame alone, at its exact size.
   Add `&theme=dark` to see the dark theme. Take a screenshot and look at it.
2. Many browser tools cannot work on a file from the disk. Then start a static web server in `aide-docs/design/ui/`
   (for example `python3 -m http.server 8777 --bind 127.0.0.1`) and open `http://localhost:8777/screens/...`.
   Stop the server when you are done.
3. If you have no browser tool, run `scripts/export-png.sh <screen file>` from the folder of this skill.
   Look at the PNG files with the image tool.
4. If nothing works, do not guess. Write the frame in "Not checked" in `overview.md`.

## Checklist

Check each frame against this list. Fix each problem, then look again. Do max 3 rounds per screen.

1. Nothing overlaps. No text runs out of its box. Nothing is cut, except text with an ellipsis on purpose.
2. Elements line up on a few vertical lines. The margins are the same as on the other screens.
3. The space is even. Groups are clear.
4. The eye goes first to the title and the main action.
5. The text is easy to read. No text is too light or too small.
6. The frame looks like the other screens and like the component sheets.
7. The states of one screen show the same data. They differ only where the state changes.
8. The content is real and fits together. The messages are the same as in the scenarios.
9. The screen fits the personality in `aide-docs/design/design-system.md`.
10. In the dark theme, nothing is lost: borders, focus rings, icons.

## Code check

1. Search the `<style>` of each screen file and `components.css` for colors (`#`, `rgb`, `hsl`) and sizes in `px` that are not tokens.
   Change each one to a token. If no token fits, it is missing in the design system: add it to "Missing in the design system".
2. Check that each frame has `id`, `data-w` and `data-h`.
