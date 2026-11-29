#!/usr/bin/env bash
# Export each frame of a mockup screen file to a PNG file.
#
#   export-png.sh [--theme light|dark] [--scale 1|2] [--list] <screen.html> [<out folder>]
#
# The script reads each <figure class="frame" id="..." data-w="..." data-h="..."> of the file.
# It opens <screen.html>?frame=<id> in a headless browser, at the size of the frame,
# and writes <out folder>/<id>.png (dark theme: <id>-dark.png).
# The default out folder is png/ next to the screen file.
#
# --list   only print the frames, do not export.
#
# It needs a Chromium-based browser: Google Chrome, Chromium, Microsoft Edge or Brave.
# To use another browser file, set AIDE_BROWSER to its path.

set -euo pipefail

usage() {
  echo "Usage: $0 [--theme light|dark] [--scale 1|2] [--list] <screen.html> [<out folder>]" >&2
  exit 2
}

theme="light"
scale="2"
list=0
file=""
out=""
while [ $# -gt 0 ]; do
  case "$1" in
    --theme) [ $# -ge 2 ] || usage; theme="$2"; shift ;;
    --scale) [ $# -ge 2 ] || usage; scale="$2"; shift ;;
    --list) list=1 ;;
    -*) usage ;;
    *)
      if [ -z "$file" ]; then file="$1"
      elif [ -z "$out" ]; then out="$1"
      else usage
      fi ;;
  esac
  shift
done
[ -n "$file" ] || usage
case "$theme" in light|dark) ;; *) usage ;; esac
case "$scale" in 1|2) ;; *) usage ;; esac
[ -f "$file" ] || { echo "No such file: $file" >&2; exit 1; }

dir="$(cd "$(dirname "$file")" && pwd)"
abs="$dir/$(basename "$file")"
[ -n "$out" ] || out="$dir/png"

# Print "id width height" for each frame. Each frame tag must be on one line.
frames() {
  grep -o '<figure [^>]*class="frame"[^>]*>' "$abs" | while IFS= read -r tag; do
    id="$(printf '%s' "$tag" | sed -n 's/.* id="\([^"]*\)".*/\1/p')"
    w="$(printf '%s' "$tag" | sed -n 's/.* data-w="\([0-9]*\)".*/\1/p')"
    h="$(printf '%s' "$tag" | sed -n 's/.* data-h="\([0-9]*\)".*/\1/p')"
    if [ -z "$id" ] || [ -z "$w" ] || [ -z "$h" ]; then
      echo "Skip (needs id, data-w and data-h): $tag" >&2
      continue
    fi
    echo "$id $w $h"
  done
}

list_out="$(frames)"
if [ -z "$list_out" ]; then
  echo "No frames found in $file" >&2
  exit 1
fi
if [ "$list" -eq 1 ]; then
  echo "$list_out"
  exit 0
fi

find_browser() {
  if [ -n "${AIDE_BROWSER:-}" ]; then
    [ -x "$AIDE_BROWSER" ] && { echo "$AIDE_BROWSER"; return 0; }
    echo "AIDE_BROWSER is not a program: $AIDE_BROWSER" >&2
    return 1
  fi
  local c
  for c in \
    "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
    "/Applications/Chromium.app/Contents/MacOS/Chromium" \
    "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge" \
    "/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" \
    "$HOME/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
    "/c/Program Files/Google/Chrome/Application/chrome.exe" \
    "/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe"; do
    [ -x "$c" ] && { echo "$c"; return 0; }
  done
  for c in google-chrome google-chrome-stable chromium chromium-browser microsoft-edge brave-browser; do
    command -v "$c" >/dev/null 2>&1 && { command -v "$c"; return 0; }
  done
  return 1
}

browser="$(find_browser)" || {
  echo "No Chromium-based browser found (Google Chrome, Chromium, Microsoft Edge or Brave)." >&2
  echo "Install one, or set AIDE_BROWSER to the path of its program." >&2
  exit 3
}

url_path="$abs"
if command -v cygpath >/dev/null 2>&1; then url_path="/$(cygpath -m "$abs")"; fi

mkdir -p "$out"
profile="$(mktemp -d)"
trap 'rm -rf "$profile"' EXIT

count=0
while read -r id w h; do
  name="$id"
  [ "$theme" = "dark" ] && name="$id-dark"
  png="$out/$name.png"
  "$browser" --headless=new --disable-gpu --hide-scrollbars --no-first-run --no-default-browser-check \
    --user-data-dir="$profile" --force-device-scale-factor="$scale" \
    --window-size="$w,$h" --virtual-time-budget=4000 \
    --screenshot="$png" "file://$url_path?frame=$id&theme=$theme" >/dev/null 2>&1 || {
      echo "Failed: $id" >&2
      continue
    }
  if [ -f "$png" ]; then
    echo "Wrote: $png"
    count=$((count + 1))
  else
    echo "Failed: $id" >&2
  fi
done <<EOF
$list_out
EOF

echo "Done: $count PNG files."
