#!/usr/bin/env bash
set -euo pipefail

# Apply all patches listed in patches/series onto a Chromium source tree.
# Usage: ./scripts/apply_patches.sh /path/to/chromium/src

CHROMIUM_SRC="${1:-}"
if [[ -z "$CHROMIUM_SRC" || ! -d "$CHROMIUM_SRC" ]]; then
  echo "Usage: $0 /path/to/chromium/src"
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
PATCHES_DIR="$REPO_ROOT/patches"
SERIES_FILE="$PATCHES_DIR/series"

if [[ ! -f "$SERIES_FILE" ]]; then
  echo "Error: $SERIES_FILE not found."
  exit 1
fi

cd "$CHROMIUM_SRC"

while IFS= read -r line || [[ -n "$line" ]]; do
  # Skip empty lines and comments
  [[ -z "$line" || "$line" =~ ^[[:space:]]*# ]] && continue
  patch_file="$PATCHES_DIR/$line"
  if [[ ! -f "$patch_file" ]]; then
    echo "Error: Patch file not found: $patch_file"
    exit 1
  fi
  echo "==> Applying $line"
  git apply --3way --whitespace=nowarn "$patch_file"
done < "$SERIES_FILE"

echo "All patches applied successfully!"
