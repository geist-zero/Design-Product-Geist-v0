#!/usr/bin/env bash
# Deploy Geist-v0 Product-Geist skills + tier1 rules to [product-project-root]/.cursor/
# Framework source stays in Product-Geist/. Does NOT create Product/ or sessions/ —
# those are created by adapt-connect-sources at the product project root.
set -euo pipefail

PRODUCT_GEIST_FROM_SCRIPT="$(cd "$(dirname "$0")/.." && pwd)"

find_merge_script() {
  local dir="$1"
  while [[ "$dir" != "/" ]]; do
    if [[ -f "$dir/scripts/merge-deploy-manifest.sh" ]]; then
      echo "$dir/scripts/merge-deploy-manifest.sh"
      return 0
    fi
    dir="$(dirname "$dir")"
  done
  return 1
}

resolve_workspace_root() {
  if [[ -n "${WORKSPACE_ROOT:-}" ]]; then cd "$WORKSPACE_ROOT" && pwd; return; fi
  if [[ -n "${1:-}" ]]; then cd "$1" && pwd; return; fi
  local cwd; cwd="$(pwd)"
  if [[ -d "$cwd/Product-Geist/skills" && "$PRODUCT_GEIST_FROM_SCRIPT" != "$cwd" ]]; then echo "$cwd"; return; fi
  echo "$PRODUCT_GEIST_FROM_SCRIPT"
}

WORKSPACE_ROOT="$(resolve_workspace_root "${1:-}")"

if [[ -d "$WORKSPACE_ROOT/Product-Geist/skills" ]]; then
  PRODUCT_GEIST_ROOT="$(cd "$WORKSPACE_ROOT/Product-Geist" && pwd)"
elif [[ "$PRODUCT_GEIST_FROM_SCRIPT" != "$WORKSPACE_ROOT" ]]; then
  PRODUCT_GEIST_ROOT="$PRODUCT_GEIST_FROM_SCRIPT"
else
  echo "ERROR: Deploy target must be a product project root, not the Product-Geist framework folder." >&2
  echo "Usage: bash Product-Geist/scripts/deploy-to-cursor.sh /path/to/product-project-root" >&2
  exit 1
fi

if [[ "$WORKSPACE_ROOT" == "$PRODUCT_GEIST_ROOT" ]]; then
  echo "ERROR: Deploy target must be a product project root, not the Product-Geist framework folder." >&2
  exit 1
fi

if [[ "$PRODUCT_GEIST_ROOT" == "$WORKSPACE_ROOT"/* ]]; then
  PG_PREFIX="${PRODUCT_GEIST_ROOT#"$WORKSPACE_ROOT"/}/"
else
  echo "ERROR: Product-Geist must live under the project root for relative skill links." >&2
  echo "  workspace: $WORKSPACE_ROOT" >&2
  echo "  framework: $PRODUCT_GEIST_ROOT" >&2
  exit 1
fi

MERGE_SCRIPT="$(find_merge_script "$PRODUCT_GEIST_ROOT" || true)"
CURSOR_DIR="$WORKSPACE_ROOT/.cursor"
mkdir -p "$CURSOR_DIR/skills" "$CURSOR_DIR/rules"
cd "$PRODUCT_GEIST_ROOT"

for f in rules/tier1/*.md; do
  base=$(basename "$f" .md)
  desc=$(head -1 "$f" | sed 's/^# //')
  {
    echo "---"
    echo "description: $desc"
    echo "alwaysApply: true"
    echo "---"
    tail -n +2 "$f"
  } > "$CURSOR_DIR/rules/product-${base}.mdc"
done

for skilldir in skills/*/; do
  name=$(basename "$skilldir")
  mkdir -p "$CURSOR_DIR/skills/$name"
  sed \
    -e "s|../../../sync/|sync/|g" \
    -e "s|../../sync/|${PG_PREFIX}sync/|g" \
    -e "s|../../OPERATOR-GUIDE.md|${PG_PREFIX}OPERATOR-GUIDE.md|g" \
    -e "s|../../../GEIST-WORKFLOW.md|GEIST-WORKFLOW.md|g" \
    -e "s|\`rules/tier2/|\`${PG_PREFIX}rules/tier2/|g" \
    -e "s|\`rules/tier1/|\`${PG_PREFIX}rules/tier1/|g" \
    "$skilldir/SKILL.md" > "$CURSOR_DIR/skills/$name/SKILL.md"
done

SKILL_COUNT=0
for _ in skills/*/; do ((SKILL_COUNT++)) || true; done

DEPLOYED_AT="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"
MANIFEST="$CURSOR_DIR/deploy-manifest.json"
PRODUCT_FRAGMENT=$(cat <<EOF
{
  "variant": "geist-v0",
  "deployedAt": "$DEPLOYED_AT",
  "workspaceRoot": "$WORKSPACE_ROOT",
  "productGeistRoot": "$PRODUCT_GEIST_ROOT",
  "pathPrefix": "$PG_PREFIX",
  "productSkillCount": $SKILL_COUNT,
  "artifactLayout": "Product/ + sessions/product/ + sync/ at product project root (created by adapt-connect-sources)"
}
EOF
)

if [[ -n "$MERGE_SCRIPT" && -f "$MERGE_SCRIPT" ]]; then
  bash "$MERGE_SCRIPT" "$MANIFEST" "$PRODUCT_FRAGMENT"
else
  echo "$PRODUCT_FRAGMENT" > "$MANIFEST"
fi

echo "Workspace: $WORKSPACE_ROOT"
echo "Product-Geist (Geist-v0): $PRODUCT_GEIST_ROOT"
echo "Deployed $SKILL_COUNT skills → $CURSOR_DIR"

if compgen -G "$WORKSPACE_ROOT/.cursor/rules/geist-*.mdc" > /dev/null; then
  echo "geist-*.mdc principle rules present in workspace .cursor/rules/"
fi
echo "Note: Product/, sessions/, sync/ are created by adapt-connect-sources — not by deploy."
