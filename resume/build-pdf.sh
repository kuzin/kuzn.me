#!/usr/bin/env bash
# Render resume/resume.html to a PDF using headless Chrome/Chromium.
#
#   ./resume/build-pdf.sh                    -> resume/resume.pdf  (preview, git-ignored)
#   ./resume/build-pdf.sh assets/resume.pdf  -> the PDF the website links to
#
# Set CHROME=/path/to/chrome to force a specific browser.
# Needs network access the first time so Source Code Pro can load from Google Fonts.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
out="${1:-$here/resume.pdf}"
case "$out" in /*) ;; *) out="$PWD/$out" ;; esac

find_chrome() {
  if [[ -n "${CHROME:-}" ]]; then echo "$CHROME"; return; fi

  local c
  for c in \
    "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
    "/Applications/Chromium.app/Contents/MacOS/Chromium" \
    "/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" \
    "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge"; do
    [[ -x "$c" ]] && { echo "$c"; return; }
  done

  # Playwright's cached headless shell (macOS / Linux)
  for c in \
    "$HOME"/Library/Caches/ms-playwright/chromium_headless_shell-*/chrome-headless-shell-mac-arm64/chrome-headless-shell \
    "$HOME"/Library/Caches/ms-playwright/chromium_headless_shell-*/chrome-headless-shell-mac-x64/chrome-headless-shell \
    "$HOME"/.cache/ms-playwright/chromium_headless_shell-*/chrome-headless-shell-linux64/chrome-headless-shell; do
    [[ -x "$c" ]] && { echo "$c"; return; }
  done

  for c in google-chrome chromium chromium-browser chrome; do
    command -v "$c" >/dev/null 2>&1 && { command -v "$c"; return; }
  done
  return 1
}

chrome="$(find_chrome)" || {
  echo "No Chrome/Chromium found. Install one or set CHROME=/path/to/chrome." >&2
  exit 1
}

mkdir -p "$(dirname "$out")"

"$chrome" \
  --headless \
  --disable-gpu \
  --no-pdf-header-footer \
  --virtual-time-budget=20000 \
  --print-to-pdf="$out" \
  "file://$here/resume.html" >/dev/null 2>&1

echo "Wrote $out"
