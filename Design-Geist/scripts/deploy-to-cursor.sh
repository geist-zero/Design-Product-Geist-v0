#!/usr/bin/env bash
# Deploy Geist-v0 Design-Geist skills + tier1 rules to [product-project-root]/.cursor/
# Merges with the Product deploy manifest. Does NOT create Design/ or sessions/.
set -euo pipefail

DESIGN_GEIST_FROM_SCRIPT="$(cd "$(dirname "$0")/.." && pwd)"

find_merge_script() {
  local dir="$1"
  while [[ "$dir" != "/" ]]; do
    if [[ -f "$dir/scripts/merge-deploy-manifest.sh" ]]; then
      echo "$dir/scripts/merge-deploy-manifest.sh"; return 0
    fi
    dir="$(dirname "$dir")"
  done
  return 1
}

resolve_workspace_root() {
  if [[ -n "${WORKSPACE_ROOT:-}" ]]; then cd "$WORKSPACE_ROOT" && pwd; return; fi
  if [[ -n "${1:-}" ]]; then cd "$1" && pwd; return; fi
  local cwd; cwd="$(pwd)"
  if [[ -d "$cwd/Design-Geist/skills" && "$DESIGN_GEIST_FROM_SCRIPT" != "$cwd" ]]; then echo "$cwd"; return; fi
  echo "$DESIGN_GEIST_FROM_SCRIPT"
}

WORKSPACE_ROOT="$(resolve_workspace_root "${1:-}")"

if [[ -d "$WORKSPACE_ROOT/Design-Geist/skills" ]]; then
  DESIGN_GEIST_ROOT="$(cd "$WORKSPACE_ROOT/Design-Geist" && pwd)"
elif [[ "$DESIGN_GEIST_FROM_SCRIPT" != "$WORKSPACE_ROOT" ]]; then
  DESIGN_GEIST_ROOT="$DESIGN_GEIST_FROM_SCRIPT"
else
  echo "ERROR: Deploy target must be a product project root, not the Design-Geist framework folder." >&2
  exit 1
fi

if [[ "$WORKSPACE_ROOT" == "$DESIGN_GEIST_ROOT" ]]; then
  echo "ERROR: Deploy target must be a product project root." >&2
  exit 1
fi

if [[ "$DESIGN_GEIST_ROOT" == "$WORKSPACE_ROOT"/* ]]; then
  DG_PREFIX="${DESIGN_GEIST_ROOT#"$WORKSPACE_ROOT"/}/"
else
  echo "ERROR: Design-Geist must live under the project root for relative skill links." >&2
  exit 1
fi

MERGE_SCRIPT="$(find_merge_script "$DESIGN_GEIST_ROOT" || true)"
CURSOR_DIR="$WORKSPACE_ROOT/.cursor"
mkdir -p "$CURSOR_DIR/skills" "$CURSOR_DIR/rules"
cd "$DESIGN_GEIST_ROOT"

for f in rules/tier1/*.md; do
  base=$(basename "$f" .md)
  desc=$(head -1 "$f" | sed 's/^# //')
  {
    echo "---"; echo "description: $desc"; echo "alwaysApply: true"; echo "---"
    tail -n +2 "$f"
  } > "$CURSOR_DIR/rules/design-${base}.mdc"
done

DEPLOYED_SKILLS=""
for skilldir in skills/*/; do
  name=$(basename "$skilldir")
  mkdir -p "$CURSOR_DIR/skills/$name"
  sed \
    -e "s|../../../sync/|sync/|g" \
    -e "s|../../sync/|${DG_PREFIX}sync/|g" \
    -e "s|../../OPERATOR-GUIDE.md|${DG_PREFIX}OPERATOR-GUIDE.md|g" \
    -e "s|../../../GEIST-WORKFLOW.md|GEIST-WORKFLOW.md|g" \
    -e "s|\`rules/tier2/|\`${DG_PREFIX}rules/tier2/|g" \
    -e "s|\`rules/tier1/|\`${DG_PREFIX}rules/tier1/|g" \
    "$skilldir/SKILL.md" > "$CURSOR_DIR/skills/$name/SKILL.md"
  DEPLOYED_SKILLS="$DEPLOYED_SKILLS $name"
done

SKILL_COUNT=0
for _ in skills/*/; do ((SKILL_COUNT++)) || true; done

DEPLOYED_AT="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"
MANIFEST="$CURSOR_DIR/deploy-manifest.json"
DESIGN_FRAGMENT=$(cat <<EOF
{
  "designGeistRoot": "$DESIGN_GEIST_ROOT",
  "designPathPrefix": "$DG_PREFIX",
  "designSkillCount": $SKILL_COUNT,
  "designDeployedAt": "$DEPLOYED_AT"
}
EOF
)

if [[ -n "$MERGE_SCRIPT" && -f "$MERGE_SCRIPT" ]]; then
  bash "$MERGE_SCRIPT" "$MANIFEST" "$DESIGN_FRAGMENT"
else
  echo "$DESIGN_FRAGMENT" > "$MANIFEST"
fi

echo "Workspace: $WORKSPACE_ROOT"
echo "Design-Geist (Geist-v0): $DESIGN_GEIST_ROOT"
echo "Deployed $SKILL_COUNT skills → $CURSOR_DIR"
echo "Note: Design/, sessions/, sync/ are created by the adapt/bind skills — not by deploy."
