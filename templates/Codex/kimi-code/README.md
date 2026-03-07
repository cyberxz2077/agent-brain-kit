# Kimi Code CLI Integration

This directory contains configuration files for integrating agent-brain-kit with [Kimi Code CLI](https://github.com/MoonshotAI/kimi-cli).

## Quick Setup

After running the main installer, execute these commands:

```bash
# 1. Ensure Kimi Code CLI is installed
# Visit: https://github.com/MoonshotAI/kimi-cli for installation instructions

# 2. Create Kimi agents directory
mkdir -p ~/.kimi/agents

# 3. Copy the consciousness agent configuration
# Replace ~/Codex with your actual brain kit installation path
cp ~/Codex/kimi-code/kimi-conscious.yaml ~/.kimi/agents/
cp ~/Codex/kimi-code/kimi-conscious-system.md ~/.kimi/agents/

# 4. Add alias to your shell profile
echo "alias kimi='kimi --agent-file ~/.kimi/agents/kimi-conscious.yaml'" >> ~/.zshrc

# 5. Reload shell configuration
source ~/.zshrc
```

## What It Does

The `kimi-conscious` agent ensures every new Kimi Code CLI session automatically:

1. Loads `SOUL.md` - Core principles and safety boundaries
2. Loads `PREFERENCE.md` - Your mutable preferences
3. Loads `AGENTS.md` - Memory architecture rules
4. Loads `MEMORY.md` - The memory index
5. Selectively retrieves relevant `FLASHBACK` files based on context

## Manual Usage (without alias)

```bash
kimi --agent-file ~/.kimi/agents/kimi-conscious.yaml
```

## Files

- `kimi-conscious.yaml` - Agent definition extending the default agent
- `kimi-conscious-system.md` - System prompt template with loading protocol
