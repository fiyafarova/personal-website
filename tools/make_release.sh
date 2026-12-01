#!/usr/bin/env bash
# Build release/site.zip containing only the files that must be published
# to the static host (InfinityFree): HTML pages, css/, js/, i18n/, assets/
# and .htaccess.
#
# Excluded on purpose: .git, tools/, AGENTS.md, README.md, .gitignore,
# the release/ output directory itself, and anything gitignored under
# assets/ (the uncropped portrait, oversized screenshot originals, etc.
# - .gitignore is the single source of truth for those).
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

# Remove anything gitignored (e.g. assets/portrait-original.jpg and any
# oversized original screenshots kept on disk for editing but never
# meant to be published) - .gitignore is the single source of truth.
while IFS= read -r -d '' f; do
  rel="${f#"$STAGING_DIR"/}"
  if git -C "$REPO_ROOT" check-ignore -q -- "$rel"; then
    rm -f "$f"
  fi
done < <(find "$STAGING_DIR" -type f -print0)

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
