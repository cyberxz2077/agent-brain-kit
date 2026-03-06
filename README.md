# agent-brain-kit

Install a layered AI brain scaffold with:

- `SOUL.md`
- `PREFERENCE.md`
- `AGENTS.md`
- `MEMORY.md`
- `Memeries/FLASHBACK/`
- `Memeries/LOGS/`
- `AI-Brain.md`

The design goal is a memory-first, filesystem-based cognitive architecture for AI CLI users who want durable principles, mutable user preferences, indexed recall, and controlled log expansion.

## Recommended Repository Name

Recommended default name:

- `agent-brain-kit`

Good alternatives:

- `ai-brain-kit`
- `agent-memory-bootstrap`

## Install Options

### 1. curl | bash

Set your published repository once:

```bash
export AI_BRAIN_REPO="cyberxz2077/agent-brain-kit"
curl -fsSL https://raw.githubusercontent.com/cyberxz2077/agent-brain-kit/main/install.sh | bash
```

Optional target path:

```bash
AI_BRAIN_REPO="cyberxz2077/agent-brain-kit" \
AI_BRAIN_TARGET="$HOME/Codex" \
curl -fsSL https://raw.githubusercontent.com/cyberxz2077/agent-brain-kit/main/install.sh | bash
```

### 2. uvx

```bash
uvx agent-brain-kit --target ~/Codex
```

### 3. npx

```bash
npx agent-brain-kit --target ~/Codex
```

## Local Development

### Python

```bash
python3 python/agent_memory_bootstrap/cli.py --target ~/Codex-test --force
```

### Node

```bash
node node/bin/ai-brain-init.js --target ~/Codex-test --force
```

### Shell

```bash
bash install.sh --force
```

## What Gets Installed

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

## Architecture

- `SOUL.md`: the AI's stable core principles
- `PREFERENCE.md`: mutable user-specific preferences
- `MEMORY.md`: small root index
- `FLASHBACK/`: event- and topic-based recall
- `LOGS/`: fuller chronological context

Retrieval rule:

- auto-load only `FLASHBACK`
- open `LOGS` only after a relevant flashback is selected

## Publishing Notes

- Published repository: `cyberxz2077/agent-brain-kit`
- If you publish to PyPI or npm, keep the CLI name `ai-brain-init` for consistency across install methods.
