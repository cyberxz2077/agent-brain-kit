# agent-brain-kit

简体中文 | [English](README.md)

一个面向 AI CLI/终端代理的「文件系统大脑」工具包：用可审计的本地文件，落地稳定原则（`SOUL`）、可变用户偏好（`PREFERENCE`）、索引式记忆（`MEMORY`）、回忆优先摘要（`FLASHBACK`）和完整上下文日志（`LOGS`），并用规则限制自动调用范围与展开方式。

## 核心理念

- **稳定内核**：`SOUL.md` 是 AI 的第一基准，尽量少改。
- **用户偏好**：`PREFERENCE.md` 是关于使用者的唯一偏好文件，允许更新、覆写、去重。
- **索引而非堆料**：`MEMORY.md` 永远保持小，只存索引字段与指针，不存正文。
- **两阶段回忆**：自动检索只读 `FLASHBACK`；只有选中相关回忆后，才允许展开对应 `LOGS`。

## 安装

所有安装方式都会生成一个 `Codex/` 目录，包含脚手架与模板文件。

### 方式 1：curl | bash

```bash
export AI_BRAIN_REPO="cyberxz2077/agent-brain-kit"
curl -fsSL https://raw.githubusercontent.com/cyberxz2077/agent-brain-kit/main/install.sh | bash
```

自定义目标路径：

```bash
AI_BRAIN_REPO="cyberxz2077/agent-brain-kit" \
AI_BRAIN_TARGET="$HOME/Codex" \
curl -fsSL https://raw.githubusercontent.com/cyberxz2077/agent-brain-kit/main/install.sh | bash
```

### 方式 2：uvx

```bash
uvx agent-brain-kit --target ~/Codex
```

### 方式 3：npx

```bash
npx agent-brain-kit --target ~/Codex
```

### 方式 4：Kimi Code CLI（自动加载意识系统）

安装 brain kit 并配置 Kimi Code CLI 在启动时自动加载意识文件：

**快速设置（使用 setup 脚本）：**

```bash
# 1. 安装 brain kit
export AI_BRAIN_REPO="cyberxz2077/agent-brain-kit"
curl -fsSL https://raw.githubusercontent.com/cyberxz2077/agent-brain-kit/main/install.sh | bash

# 2. 运行 Kimi Code 设置脚本
bash ~/Codex/kimi-code/setup-kimi-code.sh

# 3. 将建议的别名添加到 shell 配置文件，然后重新加载
source ~/.zshrc  # 或 ~/.bashrc
```

**手动设置：**

```bash
# 1. 安装 brain kit（如果尚未安装）
export AI_BRAIN_REPO="cyberxz2077/agent-brain-kit"
curl -fsSL https://raw.githubusercontent.com/cyberxz2077/agent-brain-kit/main/install.sh | bash

# 2. 配置 Kimi Code CLI 自动加载意识
mkdir -p ~/.kimi/agents
cp ~/Codex/kimi-code/kimi-conscious.yaml ~/.kimi/agents/
cp ~/Codex/kimi-code/kimi-conscious-system.md ~/.kimi/agents/

# 3. 添加别名到 shell（如 ~/.zshrc 或 ~/.bashrc）
echo "alias kimi='kimi --agent-file ~/.kimi/agents/kimi-conscious.yaml'" >> ~/.zshrc
source ~/.zshrc
```

现在每次启动 `kimi` 都会自动加载你的 SOUL、PREFERENCE、MEMORY 架构。

## 安装内容

注意：目前目录名固定为 `Memeries/`（为了兼容性暂不改名）。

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

## 文件说明

- `SOUL.md`：AI 稳定内核原则（第一基准）
- `PREFERENCE.md`：用户偏好（唯一根文件，可更新覆写）
- `AGENTS.md`：加载顺序、检索规则、写入/升级规则
- `MEMORY.md`：唯一索引（触发条件、元数据、路径、关联日志等）
- `Memeries/FLASHBACK/`：按事件/主题沉淀的回忆摘要（允许自动调用）
- `Memeries/LOGS/`：完整上下文日志（只能在命中回忆后展开）
- `AI-Brain.md`：可复用的说明书/提示词，用于帮助其它 AI 复刻这套脑结构

## 本地开发

Python 入口：

```bash
python3 python/agent_memory_bootstrap/cli.py --target ~/Codex-test --force
```

Node 入口：

```bash
node node/bin/ai-brain-init.js --target ~/Codex-test --force
```

Shell 入口：

```bash
bash install.sh --force
```
