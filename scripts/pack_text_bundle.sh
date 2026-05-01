#!/usr/bin/env bash
# pack_text_bundle.sh
# Pack the agent-skills text bundle for drag-and-drop hosts.
# Output: dist/research-audit-loop-skills-v0.1.0-text-bundle.zip

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

cd "$REPO_ROOT"

VERSION="0.1.0"
OUT="dist/research-audit-loop-skills-v${VERSION}-text-bundle.zip"

mkdir -p dist

echo "Packing text bundle: $OUT"

# The text bundle includes everything except .git, dist itself, and build artifacts.
# Build artifacts (PRIVACY_BLOCKLIST.md) are repo-only.
zip -r "$OUT" . \
  -x '.git/*' \
  -x 'dist/*' \
  -x 'build/*' \
  -x '.github/*' \
  -x 'scripts/pack_text_bundle.sh' \
  > /dev/null

echo "  Wrote: $OUT ($(stat -c %s "$OUT" 2>/dev/null || stat -f %z "$OUT") bytes)"
echo
echo "To use the text bundle in a drag-and-drop host (NotebookLM,"
echo "Claude project, custom Gem, custom GPT):"
echo "  1. Unzip $OUT."
echo "  2. Upload all files to the host."
echo "  3. Paste the prompt from packets/PROCEED.md."
