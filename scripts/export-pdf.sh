#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INPUT_HTML="$ROOT_DIR/index.html"
OUTPUT_PDF="${1:-$ROOT_DIR/VV-Studios-Editor-Handbook.pdf}"

find_chrome() {
  for bin in chromium google-chrome chromium-browser chrome; do
    if command -v "$bin" >/dev/null 2>&1; then
      command -v "$bin"
      return 0
    fi
  done

  if [ -x "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" ]; then
    echo "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
    return 0
  fi

  for win_bin in \
    "/c/Program Files/Google/Chrome/Application/chrome.exe" \
    "/c/Program Files (x86)/Google/Chrome/Application/chrome.exe" \
    "/c/Program Files/Microsoft/Edge/Application/msedge.exe" \
    "/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe"; do
    if [ -x "$win_bin" ]; then
      echo "$win_bin"
      return 0
    fi
  done

  return 1
}

CHROME="$(find_chrome || true)"
if [ -z "$CHROME" ]; then
  echo "Error: Chrome or Chromium not found. Install Chromium/Chrome, or open index.html in a browser and Print -> Save as PDF." >&2
  exit 1
fi

INPUT_URI="file://$INPUT_HTML"
PDF_ARG="$OUTPUT_PDF"
if command -v cygpath >/dev/null 2>&1; then
  INPUT_URI="file:///$(cygpath -m "$INPUT_HTML")"
  PDF_ARG="$(cygpath -w "$OUTPUT_PDF")"
fi

"$CHROME" \
  --headless=new \
  --disable-gpu \
  --no-sandbox \
  --print-to-pdf="$PDF_ARG" \
  --print-to-pdf-no-header \
  --generate-pdf-document-outline \
  --no-pdf-header-footer \
  "$INPUT_URI"

echo "Exported PDF: $OUTPUT_PDF"
