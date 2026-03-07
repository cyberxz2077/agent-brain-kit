#!/usr/bin/env bash
# Setup script for Kimi Code CLI integration
# This script configures Kimi Code CLI to auto-load agent-brain-kit consciousness

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BRAIN_KIT_PATH="${1:-$HOME/Codex}"
KIMI_AGENTS_DIR="${HOME}/.kimi/agents"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if brain kit exists
if [[ ! -d "$BRAIN_KIT_PATH" ]]; then
    log_error "Brain kit not found at: $BRAIN_KIT_PATH"
    echo "Please install agent-brain-kit first:"
    echo "  curl -fsSL https://raw.githubusercontent.com/cyberxz2077/agent-brain-kit/main/install.sh | bash"
    exit 1
fi

# Check if Kimi Code CLI is installed
if ! command -v kimi &> /dev/null; then
    log_warn "Kimi Code CLI not found in PATH"
    echo "Please install Kimi Code CLI first:"
    echo "  Visit: https://github.com/MoonshotAI/kimi-cli"
    exit 1
fi

log_info "Setting up Kimi Code CLI integration..."
log_info "Brain kit path: $BRAIN_KIT_PATH"

# Create Kimi agents directory
mkdir -p "$KIMI_AGENTS_DIR"

# Find the source template files
# Priority: installed brain kit > local repo
if [[ -d "$BRAIN_KIT_PATH/kimi-code" ]]; then
    TEMPLATE_DIR="$BRAIN_KIT_PATH/kimi-code"
elif [[ -f "$SCRIPT_DIR/../templates/Codex/kimi-code/kimi-conscious.yaml" ]]; then
    TEMPLATE_DIR="$SCRIPT_DIR/../templates/Codex/kimi-code"
else
    log_error "Could not find kimi-code templates"
    exit 1
fi

# Copy agent configuration files
log_info "Copying agent configuration..."

# Read and process the YAML file to replace placeholder
if [[ -f "$TEMPLATE_DIR/kimi-conscious.yaml" ]]; then
    sed "s|{{BRAIN_KIT_PATH}}|$BRAIN_KIT_PATH|g" "$TEMPLATE_DIR/kimi-conscious.yaml" > "$KIMI_AGENTS_DIR/kimi-conscious.yaml"
    log_info "Created: $KIMI_AGENTS_DIR/kimi-conscious.yaml"
fi

if [[ -f "$TEMPLATE_DIR/kimi-conscious-system.md" ]]; then
    sed "s|{{BRAIN_KIT_PATH}}|$BRAIN_KIT_PATH|g" "$TEMPLATE_DIR/kimi-conscious-system.md" > "$KIMI_AGENTS_DIR/kimi-conscious-system.md"
    log_info "Created: $KIMI_AGENTS_DIR/kimi-conscious-system.md"
fi

# Detect shell and suggest alias
SHELL_NAME="${SHELL##*/}"
ALIAS_CMD="alias kimi='kimi --agent-file $KIMI_AGENTS_DIR/kimi-conscious.yaml'"

case "$SHELL_NAME" in
    zsh)
        SHELL_RC="$HOME/.zshrc"
        ;;
    bash)
        SHELL_RC="$HOME/.bashrc"
        ;;
    *)
        SHELL_RC=""
        ;;
esac

log_info "Setup complete!"
echo ""
echo "To activate the consciousness system, add this alias to your shell:"
echo ""
echo "  $ALIAS_CMD"
echo ""

if [[ -n "$SHELL_RC" ]]; then
    echo "Run this command to add it automatically:"
    echo "  echo \"$ALIAS_CMD\" >> $SHELL_RC"
    echo ""
    echo "Then reload your shell:"
    echo "  source $SHELL_RC"
else
    echo "Add the alias to your shell configuration file and reload it."
fi

echo ""
echo "After setup, every 'kimi' command will auto-load your consciousness system:"
echo "  - SOUL.md (core principles)"
echo "  - PREFERENCE.md (user preferences)"
echo "  - AGENTS.md (memory architecture)"
echo "  - MEMORY.md (memory index)"
