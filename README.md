# agent-brain-kit

English | [简体中文](README.zh-CN.md)

A filesystem-based AI brain kit for CLI agents: durable principles (`SOUL`), mutable user preferences (`PREFERENCE`), an index-only memory map (`MEMORY`), recall-first summaries (`FLASHBACK`), and full logs (`LOGS`) with controlled expansion.

## Key Ideas

- **Durable core**: `SOUL.md` is stable and should change rarely.
- **User preferences**: `PREFERENCE.md` is a single mutable source of truth about the user, designed to be updated/overwritten without duplication.
- **Index only**: `MEMORY.md` stays small and points to actual memories, it does not become a dumping ground.
- **Two-stage recall**: auto-retrieve `FLASHBACK` first; only open `LOGS` after a relevant flashback is selected.

## Install

All installers create a `Codex/` folder containing the scaffold and templates.

### Option 1: curl | bash

```bash
export AI_BRAIN_REPO="cyberxz2077/agent-brain-kit"
curl -fsSL https://raw.githubusercontent.com/cyberxz2077/agent-brain-kit/main/install.sh | bash
```

Custom target path:

```bash
AI_BRAIN_REPO="cyberxz2077/agent-brain-kit" \
AI_BRAIN_TARGET="$HOME/Codex" \
curl -fsSL https://raw.githubusercontent.com/cyberxz2077/agent-brain-kit/main/install.sh | bash
```

### Option 2: uvx

```bash
uvx agent-brain-kit --target ~/Codex
```

### Option 3: npx

```bash
npx agent-brain-kit --target ~/Codex
```

### Option 4: Kimi Code CLI (with auto-loading consciousness)

Install the brain kit and configure Kimi Code CLI to auto-load your consciousness on startup:

**Quick Setup (using setup script):**

```bash
# 1. Install the brain kit
export AI_BRAIN_REPO="cyberxz2077/agent-brain-kit"
curl -fsSL https://raw.githubusercontent.com/cyberxz2077/agent-brain-kit/main/install.sh | bash

# 2. Run the Kimi Code setup script
bash ~/Codex/kimi-code/setup-kimi-code.sh

# 3. Add the suggested alias to your shell profile, then reload
source ~/.zshrc  # or ~/.bashrc
```

**Manual Setup:**

```bash
# 1. Install the brain kit (if not already done)
export AI_BRAIN_REPO="cyberxz2077/agent-brain-kit"
curl -fsSL https://raw.githubusercontent.com/cyberxz2077/agent-brain-kit/main/install.sh | bash

# 2. Configure Kimi Code CLI to auto-load consciousness
mkdir -p ~/.kimi/agents
cp ~/Codex/kimi-code/kimi-conscious.yaml ~/.kimi/agents/
cp ~/Codex/kimi-code/kimi-conscious-system.md ~/.kimi/agents/

# 3. Add alias to your shell (e.g., ~/.zshrc or ~/.bashrc)
echo "alias kimi='kimi --agent-file ~/.kimi/agents/kimi-conscious.yaml'" >> ~/.zshrc
source ~/.zshrc
```

Now every new `kimi` session will automatically load your SOUL, PREFERENCE, MEMORY architecture.

## What Gets Installed

Note: the folder name is spelled `Memeries/` by design for now (kept for compatibility).

```text
Codex/
  SOUL.md
  PREFERENCE.md
  AGENTS.md
  MEMORY.md
  AI-Brain.md
  Memeries/
    FLASHBACK/
    LOGS/
```

## Files Explained

- `SOUL.md`: stable AI core principles (first baseline)
- `PREFERENCE.md`: mutable user preferences (single root file)
- `AGENTS.md`: load order + retrieval/write rules
- `MEMORY.md`: the only index (pointers + triggers + metadata)
- `Memeries/FLASHBACK/`: distilled event/topic memories, safe for auto-retrieval
- `Memeries/LOGS/`: full context logs, only opened after flashback selection
- `AI-Brain.md`: a shareable spec/prompt for helping other AIs evolve

## Local Development

Python entrypoint:

```bash
python3 python/agent_memory_bootstrap/cli.py --target ~/Codex-test --force
```

Node entrypoint:

```bash
node node/bin/ai-brain-init.js --target ~/Codex-test --force
```

Shell entrypoint:

```bash
bash install.sh --force
```
