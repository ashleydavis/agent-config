#!/usr/bin/env bash
# Renders every diagrams/*.mmd file to an SVG beside it.
# Mermaid needs a Chromium. Set CHROME_PATH to use your own; the default is
# the newest Chromium in Playwright's cache.
set -euo pipefail
cd "$(dirname "$0")"

chrome="${CHROME_PATH:-$(ls -d "$HOME"/.cache/ms-playwright/chromium-*/chrome-linux64/chrome 2>/dev/null | sort -V | tail -1)}"
if [[ -z "$chrome" || ! -x "$chrome" ]]; then
  echo "No Chromium found. Set CHROME_PATH to a Chrome or Chromium binary." >&2
  exit 1
fi

mkdir -p tmp
printf '{ "executablePath": "%s", "args": ["--no-sandbox"] }\n' "$chrome" > tmp/puppeteer-config.json

for source in diagrams/*.mmd; do
  ./node_modules/.bin/mmdc --quiet \
    --puppeteerConfigFile tmp/puppeteer-config.json \
    --configFile mermaid-config.json \
    --backgroundColor transparent \
    --input "$source" --output "${source%.mmd}.svg"
  echo "Rendered ${source%.mmd}.svg"
done
