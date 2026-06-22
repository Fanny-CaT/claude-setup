#!/usr/bin/env bash
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing Claude Code setup..."

# Create dirs
mkdir -p ~/.agents/agents
mkdir -p ~/.agents/skills
mkdir -p ~/.claude

# Install agents
echo "→ Installing agents..."
for agent_dir in "$REPO_DIR/agents"/*/; do
  agent_name="$(basename "$agent_dir")"
  mkdir -p ~/.agents/agents/"$agent_name"
  cp "$agent_dir/agent.json" ~/.agents/agents/"$agent_name"/agent.json
  echo "  ✓ $agent_name"
done

# Install skills
echo "→ Installing skills..."
for skill_dir in "$REPO_DIR/skills"/*/; do
  skill_name="$(basename "$skill_dir")"
  mkdir -p ~/.agents/skills/"$skill_name"
  cp "$skill_dir/SKILL.md" ~/.agents/skills/"$skill_name"/SKILL.md
  echo "  ✓ $skill_name"
done

# Symlink skills into Claude's skills directory
echo "→ Linking skills into ~/.claude/skills..."
mkdir -p ~/.claude/skills
for skill_dir in ~/.agents/skills/*/; do
  skill_name="$(basename "$skill_dir")"
  target=~/.claude/skills/"$skill_name"
  if [ ! -e "$target" ]; then
    ln -s "$skill_dir" "$target"
    echo "  ✓ linked $skill_name"
  else
    echo "  ~ $skill_name already linked, skipping"
  fi
done

# Install settings (merge if exists, replace if not)
echo "→ Installing settings.json..."
if [ -f ~/.claude/settings.json ]; then
  echo "  ~ ~/.claude/settings.json already exists — skipping (manual merge may be needed)"
  echo "    Reference: $REPO_DIR/settings.json"
else
  cp "$REPO_DIR/settings.json" ~/.claude/settings.json
  echo "  ✓ settings.json installed"
fi

echo ""
echo "Done. Restart Claude Code to pick up the new agents and skills."
