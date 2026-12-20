#!/usr/bin/env bash
set -euo pipefail

FRONTEND_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EFB_DIR="$(cd "$FRONTEND_DIR/.." && pwd)"
PROJECT_ROOT="$(cd "$EFB_DIR/.." && pwd)"
AIRCRAFT_NAME="${AIRCRAFT_NAME:-A320-251N}"
SDK_DIR="${XPLANE_SDK_DIR:-$EFB_DIR/SDK}"
BUILD_DIR="$EFB_DIR/build"
DIST_DIR="$FRONTEND_DIR/dist"
SOURCE_AIRCRAFT="$PROJECT_ROOT/$AIRCRAFT_NAME"

for tool in pnpm cmake python3 rsync ditto; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "ERROR: required tool '$tool' is not installed or not on PATH." >&2
    exit 1
  fi
done

if [[ ! -d "$SOURCE_AIRCRAFT" ]]; then
  echo "ERROR: project aircraft folder not found: $SOURCE_AIRCRAFT" >&2
  echo "Set AIRCRAFT_NAME to the aircraft folder in the project root." >&2
  exit 1
fi

if [[ ! -d "$SDK_DIR/CHeaders" ]]; then
  echo "ERROR: X-Plane SDK headers not found at $SDK_DIR/CHeaders." >&2
  echo "Set XPLANE_SDK_DIR to an X-Plane SDK 4.4.0 directory." >&2
  exit 1
fi

echo "Installing locked frontend dependencies..."
pnpm --dir "$FRONTEND_DIR" install --frozen-lockfile

echo "Building frontend..."
pnpm --dir "$FRONTEND_DIR" run build

# The browser runs the inlined bundle after the page body has been parsed.
python3 - "$DIST_DIR/index.html" <<'PY'
from pathlib import Path
import re
import sys

html_path = Path(sys.argv[1])
html = html_path.read_text()
scripts = list(re.finditer(r'<script\b([^>]*)>(.*?)</script>', html, re.DOTALL))
bundle = next(
    (match for match in scripts if 'src=' not in match.group(1) and len(match.group(2)) > 1000),
    None,
)
if bundle is None:
    raise SystemExit('ERROR: could not find the inlined frontend bundle in dist/index.html')

script = '<script>' + bundle.group(2) + '</script>'
html = html[:bundle.start()] + html[bundle.end():]
if '</body>' not in html:
    raise SystemExit('ERROR: </body> not found in dist/index.html')
html = html.replace('</body>', script + '\n  </body>', 1)
html = html.replace('<style rel="stylesheet" crossorigin>', '<style crossorigin>')
html_path.write_text(html)
PY

echo "Building X-Plane plugin..."
cmake -S "$EFB_DIR" -B "$BUILD_DIR" \
  -DCMAKE_BUILD_TYPE=Release \
  -DXPLANE_SDK_DIR="$SDK_DIR"
cmake --build "$BUILD_DIR" --config Release --parallel

PLUGIN_BINARY="$BUILD_DIR/EFB.xpl"
if [[ ! -f "$PLUGIN_BINARY" ]]; then
  echo "ERROR: plugin build completed without producing $PLUGIN_BINARY" >&2
  exit 1
fi

plugin_dir="$SOURCE_AIRCRAFT/plugins/EFB"
mkdir -p "$plugin_dir/mac_x64" "$plugin_dir/resources/www"
ditto "$PLUGIN_BINARY" "$plugin_dir/mac_x64/EFB.xpl"
rsync -a --delete "$DIST_DIR/" "$plugin_dir/resources/www/"
echo "Deployed EFB to $plugin_dir"
