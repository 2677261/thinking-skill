#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-auto}"
REPO="${REPO:-<your-username>/thinking-principles}"
BRANCH="${BRANCH:-main}"
BASE_URL="https://raw.githubusercontent.com/${REPO}/${BRANCH}"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

curl -fsSL "$BASE_URL/skills/thinking-principles/SKILL.md" -o "$TMP/SKILL.md"
curl -fsSL "$BASE_URL/skills/thinking-principles/references/domain-playbooks.md" -o "$TMP/domain-playbooks.md"
curl -fsSL "$BASE_URL/rules/always-on.md" -o "$TMP/always-on.md"

install_skill() {
  mkdir -p "$1/references"
  cp "$TMP/SKILL.md" "$1/SKILL.md"
  cp "$TMP/domain-playbooks.md" "$1/references/domain-playbooks.md"
}

upsert_rule() {
  local file="$1"
  mkdir -p "$(dirname "$file")"
  local body
  body="$(awk 'BEGIN{f=0} /^---$/{f++; next} f>=2 || f==0{print}' "$TMP/always-on.md")"
  if [ -f "$file" ] && grep -q "<!-- thinking-principles:start -->" "$file"; then
    python3 -c '
import pathlib, re, sys
p = pathlib.Path(sys.argv[1])
block = "<!-- thinking-principles:start -->\n" + sys.argv[2].strip() + "\n<!-- thinking-principles:end -->"
p.write_text(re.sub(r"<!-- thinking-principles:start -->.*?<!-- thinking-principles:end -->", block, p.read_text(), flags=re.S))
' "$file" "$body"
  else
    printf "\n<!-- thinking-principles:start -->\n%s\n<!-- thinking-principles:end -->\n" "$body" >> "$file"
  fi
}

install_target() {
  case "$1" in
    antigravity)
      install_skill "$HOME/.gemini/config/skills/thinking-principles"
      mkdir -p "$HOME/.gemini/config/rules"
      cp "$TMP/always-on.md" "$HOME/.gemini/config/rules/thinking-principles-base.md"
      echo "[OK] Antigravity installed" ;;
    claude)
      install_skill "$HOME/.claude/skills/thinking-principles"
      upsert_rule "$HOME/.claude/CLAUDE.md"
      echo "[OK] Claude Code installed" ;;
    cursor)
      install_skill "$HOME/.cursor/skills/thinking-principles"
      mkdir -p "$HOME/.cursor/rules"
      sed 's/^trigger: always_on/alwaysApply: true/' "$TMP/always-on.md" > "$HOME/.cursor/rules/thinking-principles.mdc"
      echo "[OK] Cursor installed" ;;
    codex)
      install_skill "$HOME/.codex/skills/thinking-principles"
      upsert_rule "$HOME/.codex/AGENTS.md"
      echo "[OK] Codex CLI installed" ;;
    gemini)
      install_skill "$HOME/.gemini/skills/thinking-principles"
      upsert_rule "$HOME/.gemini/GEMINI.md"
      echo "[OK] Gemini CLI installed" ;;
    *)
      echo "Unknown target: $1 (use auto|all|antigravity|claude|cursor|codex|gemini)" >&2; exit 1 ;;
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