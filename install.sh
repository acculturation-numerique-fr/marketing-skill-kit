#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODE="${1:-project}"
SKILL="marketing-skill-kit"

# --- Install skill globally for Claude Code ----------------------------------
install_claude_user() {
  mkdir -p "$HOME/.claude/skills"
  rm -rf "$HOME/.claude/skills/$SKILL"
  cp -R "$ROOT/.agents/skills/$SKILL" "$HOME/.claude/skills/"
  echo "✓ Claude global skill installed: ~/.claude/skills/$SKILL"
}

# --- Install skill + constitution globally for Codex -------------------------
install_codex_user() {
  mkdir -p "$HOME/.agents/skills"
  rm -rf "$HOME/.agents/skills/$SKILL"
  cp -R "$ROOT/.agents/skills/$SKILL" "$HOME/.agents/skills/"
  mkdir -p "$HOME/.codex"
  if [ ! -f "$HOME/.codex/AGENTS.md" ]; then
    cp "$ROOT/AGENTS.md" "$HOME/.codex/AGENTS.md"
    echo "✓ Codex constitution installed: ~/.codex/AGENTS.md"
  else
    echo "• Existing ~/.codex/AGENTS.md left untouched (append manually from $ROOT/AGENTS.md)"
  fi
  echo "✓ Codex global skill installed: ~/.agents/skills/$SKILL"
}

# --- Verify the local repo is complete + seed workspace ----------------------
install_project() {
  local missing=0
  for f in "AGENTS.md" ".agents/skills/$SKILL/SKILL.md" "methode.yaml"; do
    [ -f "$ROOT/$f" ] || { echo "✗ Missing required file: ./$f"; missing=1; }
  done
  for d in "templates" "knowledge"; do
    [ -d "$ROOT/$d" ] || { echo "✗ Missing required directory: ./$d"; missing=1; }
  done

  local ws_files
  ws_files=$(find "$ROOT/workspace" -mindepth 1 -maxdepth 1 ! -name '.gitkeep' -print -quit 2>/dev/null || true)
  if [ ! -d "$ROOT/workspace" ] || [ -z "$ws_files" ]; then
    echo "• Seeding ./workspace from ./templates..."
    mkdir -p "$ROOT/workspace"
    for f in "$ROOT"/templates/*.md; do
      [ -e "$f" ] || continue
      sed '/<!-- TEMPLATE_WARNING_START -->/,/<!-- TEMPLATE_WARNING_END -->/d' "$f" > "$ROOT/workspace/$(basename "$f")"
    done
  fi

  generate_local_settings

  [ "$missing" -eq 0 ] || { echo "Repository is not fully equipped."; exit 1; }

  echo "✓ Repository is agent-ready."
  echo "  - Constitution : ./AGENTS.md  (imported by ./CLAUDE.md for Claude Code)"
  echo "  - Skill        : ./.agents/skills/$SKILL/SKILL.md  (+ agents/openai.yaml for Codex)"
  echo "  - Methodology  : ./methode.yaml"
  echo "  - Input        : ./knowledge/   (drop your case here, then run /init)"
  echo "  - Deliverables : ./workspace/   (5 ADF files)"
  echo "  - Permissions  : ./.claude/settings.local.json  (generated, git-ignored)"
}

# --- Generate local permissions (transparent, not shipped, git-ignored) ------
# Lets Claude Code write in workspace/ without re-prompting, and HARD-BLOCKS
# edits to templates/ — enforcing the golden rule mechanically, not just in prose.
generate_local_settings() {
  local target="$ROOT/.claude/settings.local.json"
  if [ -f "$target" ]; then
    echo "• Local settings already present, left untouched: .claude/settings.local.json"
    return
  fi
  mkdir -p "$ROOT/.claude"
  cat > "$target" << 'JSON'
{
  "permissions": {
    "allow": ["Edit(workspace/**)", "Read(knowledge/**)"],
    "deny": ["Edit(templates/**)"]
  }
}
JSON
  echo "• Generated local permissions: .claude/settings.local.json"
  echo "    → allow writing in workspace/, reading knowledge/, BLOCK editing templates/"
}

# --- Reset workspace back to blank templates ---------------------------------
reset_workspace() {
  echo "• Resetting ./workspace from ./templates..."
  mkdir -p "$ROOT/workspace"
  for f in "$ROOT"/templates/*.md; do
    [ -e "$f" ] || continue
    sed '/<!-- TEMPLATE_WARNING_START -->/,/<!-- TEMPLATE_WARNING_END -->/d' "$f" > "$ROOT/workspace/$(basename "$f")"
  done
  echo "✓ Workspace reset."
}

case "$MODE" in
  user)    install_claude_user; install_codex_user ;;
  claude)  install_claude_user ;;
  codex)   install_codex_user ;;
  project) install_project ;;
  reset)   reset_workspace ;;
  *)       echo "Usage: ./install.sh [user|claude|codex|project|reset]"; exit 1 ;;
esac
