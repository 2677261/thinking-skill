#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-auto}"
REPO="${REPO:-2677261/thinking-skill}"
BRANCH="${BRANCH:-main}"
BASE_URL="https://raw.githubusercontent.com/${REPO}/${BRANCH}"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# Support both local execution inside a cloned repo and remote `curl ... | bash`
SCRIPT_DIR=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

if [ -n "$SCRIPT_DIR" ] && [ -f "$SCRIPT_DIR/skills/thinking-principles/SKILL.md" ]; then
  echo "Installing Thinking Principles from local directory: $SCRIPT_DIR"
  cp "$SCRIPT_DIR/skills/thinking-principles/SKILL.md" "$TMP/SKILL.md"
  cp "$SCRIPT_DIR/skills/thinking-principles/references/domain-playbooks.md" "$TMP/domain-playbooks.md"
  cp "$SCRIPT_DIR/rules/always-on.md" "$TMP/always-on.md"
else
  echo "Downloading Thinking Principles from ${REPO} (${BRANCH})..."
  curl -fsSL "$BASE_URL/skills/thinking-principles/SKILL.md" -o "$TMP/SKILL.md"
  curl -fsSL "$BASE_URL/skills/thinking-principles/references/domain-playbooks.md" -o "$TMP/domain-playbooks.md"
  curl -fsSL "$BASE_URL/rules/always-on.md" -o "$TMP/always-on.md"
fi

# Strip YAML frontmatter for Markdown rule files (CLAUDE.md / AGENTS.md / GEMINI.md)
awk 'BEGIN{f=0} /^---$/{f++; next} f>=2 || f==0{print}' "$TMP/always-on.md" > "$TMP/rule-body.md"
{
  printf '%s\n' "<!-- thinking-principles:start -->"
  cat "$TMP/rule-body.md"
  printf '%s\n' "<!-- thinking-principles:end -->"
} > "$TMP/rule-block.md"

install_skill() {
  local base="$1"
  mkdir -p "$base/thinking-principles/references"
  cp "$TMP/SKILL.md" "$base/thinking-principles/SKILL.md"
  cp "$TMP/domain-playbooks.md" "$base/thinking-principles/references/domain-playbooks.md"
  rm -rf "$base/complete-or-fail-honestly" "$base/research-principles-toolkit"
}

upsert_rule() {
  local file="$1"
  mkdir -p "$(dirname "$file")"
  if [ -f "$file" ] && grep -Fq "<!-- thinking-principles:start -->" "$file"; then
    awk -v start="<!-- thinking-principles:start -->" \
        -v end="<!-- thinking-principles:end -->" \
        -v blockfile="$TMP/rule-block.md" '
      $0 == start {
        while ((getline line < blockfile) > 0) print line
        close(blockfile)
        in_block = 1
        next
      }
      $0 == end { in_block = 0; next }
      !in_block { print }
    ' "$file" > "$file.tmp"
    mv "$file.tmp" "$file"
  else
    [ -f "$file" ] && printf '\n' >> "$file"
    cat "$TMP/rule-block.md" >> "$file"
  fi
}

install_target() {
  case "$1" in
    antigravity)
      install_skill "$HOME/.gemini/config/skills"
      mkdir -p "$HOME/.gemini/config/rules"
      cp "$TMP/always-on.md" "$HOME/.gemini/config/rules/thinking-principles-base.md"
      rm -f "$HOME/.gemini/config/rules/research-principles-base.md"
      echo "[OK] Antigravity installed -> ~/.gemini/config/skills/thinking-principles & rules/thinking-principles-base.md"
      ;;
    claude)
      install_skill "$HOME/.claude/skills"
      upsert_rule "$HOME/.claude/CLAUDE.md"
      echo "[OK] Claude Code installed -> ~/.claude/skills/thinking-principles & ~/.claude/CLAUDE.md"
      ;;
    cursor)
      install_skill "$HOME/.cursor/skills"
      mkdir -p "$HOME/.cursor/rules"
      sed 's/^trigger: always_on/alwaysApply: true/' "$TMP/always-on.md" > "$HOME/.cursor/rules/thinking-principles.mdc"
      echo "[OK] Cursor installed -> ~/.cursor/skills/thinking-principles & ~/.cursor/rules/thinking-principles.mdc"
      ;;
    codex)
      install_skill "$HOME/.codex/skills"
      upsert_rule "$HOME/.codex/AGENTS.md"
      echo "[OK] Codex CLI installed -> ~/.codex/skills/thinking-principles & ~/.codex/AGENTS.md"
      ;;
    gemini)
      install_skill "$HOME/.gemini/skills"
      upsert_rule "$HOME/.gemini/GEMINI.md"
      echo "[OK] Gemini CLI installed -> ~/.gemini/skills/thinking-principles & ~/.gemini/GEMINI.md"
      ;;
    *)
      echo "Unknown target: $1 (use auto|all|antigravity|claude|cursor|codex|gemini)" >&2
      exit 1
      ;;
  esac
}

if [ "$TARGET" = "all" ]; then
  for t in antigravity claude cursor codex gemini; do install_target "$t"; done
elif [ "$TARGET" = "auto" ]; then
  FOUND=0
  [ -d "$HOME/.gemini/config" ] && install_target antigravity && FOUND=1
  [ -d "$HOME/.claude" ]        && install_target claude      && FOUND=1
  [ -d "$HOME/.cursor" ]        && install_target cursor      && FOUND=1
  [ -d "$HOME/.codex" ]         && install_target codex       && FOUND=1
  [ -d "$HOME/.gemini" ]        && install_target gemini      && FOUND=1
  [ "$FOUND" -eq 0 ]            && install_target antigravity
else
  install_target "$TARGET"
fi

echo ""
echo "Done! Restart your agent or open a new chat and type /thinking-principles to verify."
