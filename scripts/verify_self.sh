#!/usr/bin/env bash
# verify_self.sh
# Privacy and conformance gate for research-audit-loop-skills.
# Exit 0 means publish-ready. Exit 1 means stop and surface to the architect.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

cd "$REPO_ROOT"

FAIL=0

ok() {
  printf "  OK   %s\n" "$1"
}

fail() {
  printf "  FAIL %s\n" "$1"
  FAIL=1
}

echo "verify_self.sh: research-audit-loop-skills"
echo "  repo: $REPO_ROOT"
echo

echo "Check 1: required root files"
for f in AGENTS.md README.md CLAUDE.md GEMINI.md LICENSE LICENSE-DOCS \
         CHANGELOG.md CONTRIBUTING.md NOTICES.md registry.yaml \
         authors.yaml .gitignore; do
  if [ -f "$f" ]; then
    ok "$f present"
  else
    fail "$f missing"
  fi
done
echo

echo "Check 2: skills directory and SKILL.md files"
if [ -d skills ]; then
  ok "skills/ directory present"
  while IFS= read -r skill_dir; do
    skill_name="$(basename "$skill_dir")"
    if [ -f "$skill_dir/SKILL.md" ]; then
      ok "skills/$skill_name/SKILL.md present"
      # Verify YAML frontmatter
      if head -n 1 "$skill_dir/SKILL.md" | grep -q '^---$'; then
        ok "skills/$skill_name/SKILL.md has YAML frontmatter"
      else
        fail "skills/$skill_name/SKILL.md missing YAML frontmatter opener"
      fi
    else
      fail "skills/$skill_name/SKILL.md missing"
    fi
  done < <(find skills -mindepth 1 -maxdepth 1 -type d)
else
  fail "skills/ directory missing"
fi
echo

echo "Check 3: privacy blocklist"
if [ -f build/PRIVACY_BLOCKLIST.md ]; then
  ok "build/PRIVACY_BLOCKLIST.md present"
  # Read non-comment, non-empty lines as blocklist terms
  HITS=0
  while IFS= read -r term; do
    [ -z "$term" ] && continue
    case "$term" in '#'*) continue ;; esac
    # Search for the term in repo files (excluding build/ itself)
    if grep -r --binary-files=without-match \
              --exclude-dir=.git \
              --exclude-dir=build \
              --exclude-dir=dist \
              -F "$term" . > /dev/null 2>&1; then
      fail "blocklist hit: $term"
      HITS=$((HITS + 1))
    fi
  done < build/PRIVACY_BLOCKLIST.md
  if [ "$HITS" -eq 0 ]; then
    ok "no blocklist hits"
  fi
else
  fail "build/PRIVACY_BLOCKLIST.md missing"
fi
echo

echo "Check 4: em-dash and en-dash usage"
# em-dash U+2014, en-dash U+2013
if grep -r --binary-files=without-match \
          --exclude-dir=.git \
          --exclude-dir=build \
          --exclude-dir=dist \
          --exclude-dir=references \
          -P '[\x{2013}\x{2014}]' . > /dev/null 2>&1; then
  fail "em-dash or en-dash found in files"
else
  ok "no em-dashes or en-dashes"
fi
echo

echo "Check 5: CHANGELOG sections"
if grep -q '^## \[Unreleased\]' CHANGELOG.md && \
   grep -q '^## \[0\.1\.0\]' CHANGELOG.md; then
  ok "CHANGELOG has [Unreleased] and [0.1.0] sections"
else
  fail "CHANGELOG missing required sections"
fi
echo

echo "Check 6: registry.yaml lists every skill"
if [ -d skills ]; then
  while IFS= read -r skill_dir; do
    skill_name="$(basename "$skill_dir")"
    skill_kebab="$(echo "$skill_name" | tr '_' '-')"
    if grep -q "name: $skill_kebab" registry.yaml; then
      ok "registry.yaml lists $skill_kebab"
    else
      fail "registry.yaml missing entry for $skill_kebab"
    fi
  done < <(find skills -mindepth 1 -maxdepth 1 -type d)
fi
echo

if [ "$FAIL" -eq 0 ]; then
  echo "verify_self.sh: PASSED (privacy gate clean)"
  exit 0
else
  echo "verify_self.sh: FAILED"
  exit 1
fi
