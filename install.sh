#!/usr/bin/env bash
set -euo pipefail

REPO_OWNER="2677261"
REPO_NAME="thinking-skill"
BRANCH="${THINKING_SKILL_BRANCH:-main}"
BASE_URL="https://raw.githubusercontent.com/${REPO_OWNER}/${REPO_NAME}/${BRANCH}"

START_MARKER="<!-- thinking-principles:start -->"
END_MARKER="<!-- thinking-principles:end -->"

TARGET="auto"
SKILL_ONLY=0

while [ "$#" -gt 0 ]; do
  case "$1" in
    auto|all|antigravity|claude|cursor|codex|gemini)
      TARGET="$1"
      shift
      ;;
    --target)
      if [ "$#" -lt 2 ]; then
        echo "Error: --target requires a value." >&2
        exit 1
      fi
      TARGET="$2"
      shift 2
      ;;
    --branch)
      if [ "$#" -lt 2 ]; then
        echo "Error: --branch requires a value." >&2
        exit 1
      fi
      BRANCH="$2"
      BASE_URL="https://raw.githubusercontent.com/${REPO_OWNER}/${REPO_NAME}/${BRANCH}"
      shift 2
      ;;
    --skill-only)
      SKILL_ONLY=1
      shift
      ;;
    -h|--help)
      cat <<'EOF'
Usage: install.sh [auto|all|antigravity|claude|cursor|codex|gemini] [--branch <branch>] [--skill-only]
EOF
      exit 0
      ;;
    *)
      echo "Error: Unknown argument '$1'. Valid targets: auto, all, antigravity, claude, cursor, codex, gemini." >&2
      exit 1
      ;;
  esac
done

case "$TARGET" in
  auto|all|antigravity|claude|cursor|codex|gemini) ;;
  *)
    echo "Error: Invalid target '$TARGET'. Valid targets: auto, all, antigravity, claude, cursor, codex, gemini." >&2
    exit 1
    ;;
esac

TMP_DIR="$(mktemp -d)"
cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

SCRIPT_DIR=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

fetch_file() {
  local rel_path="$1"
  local dest="$2"

  if [ -n "$SCRIPT_DIR" ] && [ -f "${SCRIPT_DIR}/${rel_path}" ]; then
    cp "${SCRIPT_DIR}/${rel_path}" "$dest"
  else
    if ! command -v curl >/dev/null 2>&1; then
      echo "Error: curl is required to download ${rel_path}." >&2
      exit 1
    fi
    curl -fsSL "${BASE_URL}/${rel_path}" -o "$dest"
  fi

  if [ ! -s "$dest" ]; then
    echo "Error: Failed to retrieve non-empty file for ${rel_path}." >&2
    exit 1
  fi
}

strip_frontmatter() {
  local src="$1"
  local dst="$2"
  awk '
    { sub(/\r$/, "") }
    NR == 1 && /^---[[:space:]]*$/ { in_fm = 1; next }
    in_fm && /^---[[:space:]]*$/ { in_fm = 0; skip_blank = 1; next }
    in_fm { next }
    skip_blank && /^[[:space:]]*$/ { next }
    { skip_blank = 0; print }
  ' "$src" > "$dst"
}

upsert_managed_block() {
  local target_file="$1"
  local body_file="$2"
  local block_file="${TMP_DIR}/managed-block.md"
  local out_file="${TMP_DIR}/upsert-out.md"

  mkdir -p "$(dirname "$target_file")"

  {
    printf '%s\n' "$START_MARKER"
    cat "$body_file"
    printf '%s\n' "$END_MARKER"
  } > "$block_file"

  if [ ! -s "$target_file" ]; then
    cp "$block_file" "$target_file"
    return
  fi

  local has_both=0
  if grep -Fxq "$START_MARKER" "$target_file" && grep -Fxq "$END_MARKER" "$target_file"; then
    has_both=1
  fi

  awk -v start="$START_MARKER" -v end="$END_MARKER" -v has_both="$has_both" '
    FNR == NR {
      sub(/\r$/, "")
      block = (NR == 1 ? $0 : block "\n" $0)
      next
    }
    { sub(/\r$/, ""); target_lines++ }
    has_both == 1 && $0 == start && !replaced {
      print block
      in_block = 1
      replaced = 1
      next
    }
    in_block && $0 == end {
      in_block = 0
      next
    }
    !in_block { print }
    END {
      if (!replaced) {
        if (target_lines > 0) print ""
        print block
      }
    }
  ' "$block_file" "$target_file" > "$out_file"

  mv "$out_file" "$target_file"
}

assert_written() {
  local path="$1"
  if [ ! -s "$path" ]; then
    echo "Error: Verification failed — missing or empty file at ${path}" >&2
    exit 1
  fi
}

TARGETS=()
if [ "$TARGET" = "all" ]; then
  TARGETS=(antigravity claude cursor codex gemini)
elif [ "$TARGET" != "auto" ]; then
  TARGETS=("$TARGET")
else
  if [ -d "${HOME}/.gemini/config" ] || command -v antigravity >/dev/null 2>&1; then
    TARGETS+=(antigravity)
  fi
  if [ -d "${HOME}/.claude" ] || command -v claude >/dev/null 2>&1; then
    TARGETS+=(claude)
  fi
  if [ -d "${HOME}/.cursor" ] || command -v cursor >/dev/null 2>&1; then
    TARGETS+=(cursor)
  fi
  if [ -d "${HOME}/.codex" ] || command -v codex >/dev/null 2>&1; then
    TARGETS+=(codex)
  fi
  if command -v gemini >/dev/null 2>&1 || [ -f "${HOME}/.gemini/GEMINI.md" ] || [ -d "${HOME}/.gemini/skills" ] || [ -f "${HOME}/.gemini/settings.json" ]; then
    TARGETS+=(gemini)
  fi
fi

if [ "${#TARGETS[@]}" -eq 0 ]; then
  echo "Error: No supported agent directories detected under ${HOME}." >&2
  echo "Re-run with an explicit target: bash -s -- <antigravity|claude|cursor|codex|gemini|all>" >&2
  exit 1
fi

echo "Fetching thinking-principles files (${BRANCH})..."
SKILL_SRC="${TMP_DIR}/SKILL.md"
LENSES_SRC="${TMP_DIR}/lenses.md"
PLAYBOOK_SRC="${TMP_DIR}/domain-playbooks.md"
ALWAYS_ON_RAW="${TMP_DIR}/always-on-raw.md"
ALWAYS_ON_BODY="${TMP_DIR}/always-on-body.md"
CURSOR_RULE="${TMP_DIR}/thinking-principles.mdc"

fetch_file "skills/thinking-principles/SKILL.md" "$SKILL_SRC"
fetch_file "skills/thinking-principles/references/lenses.md" "$LENSES_SRC"
fetch_file "skills/thinking-principles/references/domain-playbooks.md" "$PLAYBOOK_SRC"
fetch_file "rules/always-on.md" "$ALWAYS_ON_RAW"
strip_frontmatter "$ALWAYS_ON_RAW" "$ALWAYS_ON_BODY"

{
  cat <<'EOF'
---
description: "Always-on execution integrity contract and selective 5-category reasoning gate routing to thinking-principles."
alwaysApply: true
---

EOF
  cat "$ALWAYS_ON_BODY"
} > "$CURSOR_RULE"

install_agent() {
  local agent="$1"
  local skill_dir=""
  local rule_path=""
  local rule_mode=""

  case "$agent" in
    antigravity)
      skill_dir="${HOME}/.gemini/config/skills/thinking-principles"
      rule_path="${HOME}/.gemini/config/rules/thinking-principles-base.md"
      rule_mode="raw"
      ;;
    claude)
      skill_dir="${HOME}/.claude/skills/thinking-principles"
      rule_path="${HOME}/.claude/CLAUDE.md"
      rule_mode="append"
      ;;
    cursor)
      skill_dir="${HOME}/.cursor/skills/thinking-principles"
      rule_path="${HOME}/.cursor/rules/thinking-principles.mdc"
      rule_mode="cursor"
      ;;
    codex)
      skill_dir="${HOME}/.codex/skills/thinking-principles"
      rule_path="${HOME}/.codex/AGENTS.md"
      rule_mode="append"
      ;;
    gemini)
      skill_dir="${HOME}/.gemini/skills/thinking-principles"
      rule_path="${HOME}/.gemini/GEMINI.md"
      rule_mode="append"
      ;;
  esac

  mkdir -p "${skill_dir}/references"
  cp "$SKILL_SRC" "${skill_dir}/SKILL.md"
  cp "$LENSES_SRC" "${skill_dir}/references/lenses.md"
  cp "$PLAYBOOK_SRC" "${skill_dir}/references/domain-playbooks.md"
  assert_written "${skill_dir}/SKILL.md"
  assert_written "${skill_dir}/references/lenses.md"
  assert_written "${skill_dir}/references/domain-playbooks.md"

  if [ "$SKILL_ONLY" -eq 0 ]; then
    mkdir -p "$(dirname "$rule_path")"
    case "$rule_mode" in
      raw)    cp "$ALWAYS_ON_RAW" "$rule_path" ;;
      cursor) cp "$CURSOR_RULE" "$rule_path" ;;
      append) upsert_managed_block "$rule_path" "$ALWAYS_ON_BODY" ;;
    esac
    assert_written "$rule_path"
    echo "[OK] ${agent} -> Skill: ${skill_dir} | Gate: ${rule_path}"
  else
    echo "[OK] ${agent} -> Skill: ${skill_dir} (always-on gate skipped)"
  fi
}

for agent in "${TARGETS[@]}"; do
  install_agent "$agent"
done

echo "Done. Installed for: ${TARGETS[*]}"
