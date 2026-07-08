#!/usr/bin/env bash
# Verify Geist-v0 framework integrity: required surfaces, skill counts, and
# per-skill REVIEW BLOCK / Completion report structure. Exit 0 = CLEAR.
set -uo pipefail

ROOT="${1:-$(cd "$(dirname "$0")/.." && pwd)}"
FAIL=0
note() { echo "  - $1"; }
fail() { echo "FAIL: $1"; FAIL=1; }

echo "Geist-v0 integrity check: $ROOT"

# Required surfaces
for f in \
  "GEIST-WORKFLOW.md" "README.md" "sync/SOURCE-SYNC.md" \
  "Product-Geist/OPERATOR-GUIDE.md" "Product-Geist/README.md" \
  "Product-Geist/sync/JIRA-SYNC.md" "Product-Geist/sync/CONFLUENCE-SYNC.md" \
  "Product-Geist/scripts/deploy-to-cursor.sh" \
  "Design-Geist/OPERATOR-GUIDE.md" "Design-Geist/README.md" \
  "Design-Geist/sync/FIGMA-SYNC.md" \
  "Design-Geist/scripts/deploy-to-cursor.sh" \
  "scripts/merge-deploy-manifest.sh"; do
  [[ -f "$ROOT/$f" ]] || fail "missing required surface: $f"
done

# Required tier1 rules (both modules)
for m in Product-Geist Design-Geist; do
  for r in 00-mental-models-and-expectations 10-session-and-gates \
           11-artifact-chain-and-consistency 12-artifact-paths \
           15-workflow-navigation source-update-etiquette; do
    [[ -f "$ROOT/$m/rules/tier1/$r.md" ]] || fail "missing $m tier1 rule: $r.md"
  done
done
[[ -f "$ROOT/Design-Geist/rules/tier1/13-local-sketch-first.md" ]] || fail "missing Design G25 rule"

# Skill counts
PC=$(find "$ROOT/Product-Geist/skills" -maxdepth 1 -mindepth 1 -type d 2>/dev/null | wc -l | tr -d ' ')
DC=$(find "$ROOT/Design-Geist/skills" -maxdepth 1 -mindepth 1 -type d 2>/dev/null | wc -l | tr -d ' ')
note "Product skills: $PC (expected 13)"
note "Design skills: $DC (expected 17)"
[[ "$PC" == "13" ]] || fail "Product skill count $PC != 13"
[[ "$DC" == "17" ]] || fail "Design skill count $DC != 17"

# Each SKILL.md has REVIEW BLOCK or Completion report
while IFS= read -r skill; do
  if ! grep -qE "## (REVIEW BLOCK|Completion report)" "$skill"; then
    fail "skill missing REVIEW BLOCK / Completion report: ${skill#$ROOT/}"
  fi
  if ! grep -q "^name:" "$skill"; then
    fail "skill missing frontmatter name: ${skill#$ROOT/}"
  fi
done < <(find "$ROOT/Product-Geist/skills" "$ROOT/Design-Geist/skills" -name SKILL.md 2>/dev/null)

# Product-agnostic: no hard-coded customfield IDs in skills/rules
if grep -rqE "customfield_[0-9]+" "$ROOT/Product-Geist" "$ROOT/Design-Geist" 2>/dev/null; then
  fail "hard-coded customfield_* id found — must be discovered dynamically"
fi

# Technology-agnostic: no fixed platform enum or default stack placeholder.
# Platforms must come only from sync/platform-profile.md.
SRC=("$ROOT/Product-Geist" "$ROOT/Design-Geist" "$ROOT/GEIST-WORKFLOW.md" "$ROOT/README.md" "$ROOT/sync")
if grep -rqE 'Web/Mobile/Backend|\`Web\`, \`Mobile\`|\[mobileStack\]|mobileStack' "${SRC[@]}" 2>/dev/null; then
  fail "fixed platform enum / default stack found — platforms must come from sync/platform-profile.md"
fi

# Required platform-profile surfaces
[[ -f "$ROOT/Product-Geist/scaffold/sync/platform-profile.md" ]] || fail "missing platform-profile scaffold"
[[ -f "$ROOT/Product-Geist/rules/tier2/platform-profile.md" ]] || fail "missing platform-profile tier2 rule"

# Zero Notion: this variant is Jira/Confluence/Figma only.
if grep -rqiE "notion" "${SRC[@]}" 2>/dev/null; then
  fail "Notion reference found — Geist-v0 is Jira/Confluence/Figma only"
fi

if [[ "$FAIL" == "0" ]]; then
  echo "RESULT: CLEAR"
else
  echo "RESULT: BLOCKED"
fi
exit "$FAIL"
