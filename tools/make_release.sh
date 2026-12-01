#!/usr/bin/env bash
# Build release/site.zip containing only the files that must be published
# to the static host (InfinityFree): HTML pages, css/, js/, i18n/, assets/
# (minus the original, uncropped portrait) and .htaccess.
#
# Excluded on purpose: .git, tools/, AGENTS.md, README.md, .gitignore,
# assets/portrait-original.jpg, and the release/ output directory itself.
#
# Usage: tools/make_release.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
RELEASE_DIR="$REPO_ROOT/release"
OUT_ZIP="$RELEASE_DIR/site.zip"
STAGING_DIR="$(mktemp -d)"

cleanup() {
  rm -rf "$STAGING_DIR"
}
trap cleanup EXIT

if ! command -v zip >/dev/null 2>&1; then
  echo "error: the 'zip' command is required but was not found" >&2
  exit 1
fi

cd "$REPO_ROOT"

echo "Staging publishable files in $STAGING_DIR ..."

# HTML pages at the repo root
cp -- *.html "$STAGING_DIR"/

# Whole directories that must ship as-is
cp -R css "$STAGING_DIR"/
cp -R js "$STAGING_DIR"/
cp -R i18n "$STAGING_DIR"/
cp -R assets "$STAGING_DIR"/

# The uncropped original portrait must never be published
rm -f "$STAGING_DIR/assets/portrait-original.jpg"

# Drop macOS Finder metadata files if any slipped into assets/
find "$STAGING_DIR" -name ".DS_Store" -delete

# Server config (dotfile - not matched by the *.html glob above)
cp -- .htaccess "$STAGING_DIR"/

mkdir -p "$RELEASE_DIR"
rm -f "$OUT_ZIP"

( cd "$STAGING_DIR" && zip -r -X -q "$OUT_ZIP" . )

echo ""
echo "Created $OUT_ZIP"
echo ""
echo "Contents:"
unzip -l "$OUT_ZIP"
