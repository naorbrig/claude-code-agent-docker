#!/bin/bash
set -e

export PATH="/home/node/.bun/bin:/home/node/.local/bin:$PATH"

# ─── Agent name from env (default: claude) ───
AGENT_NAME="${AGENT_NAME:-claude}"
AGENT_MODEL="${AGENT_MODEL:-sonnet}"

# Configure git
git config --global user.name "$AGENT_NAME"
git config --global user.email "${AGENT_NAME,,}@localhost"

# ─── Skip all interactive prompts ───
python3 -c "
import json, os
path = os.path.expanduser('~/.claude.json')
try:
    cfg = json.load(open(path))
except:
    cfg = {}
cfg['hasCompletedOnboarding'] = True
cfg['hasTrustDialogAccepted'] = True
cfg['bypassPermissionsAccepted'] = True
cfg['skipDangerousModePermissionPrompt'] = True
projects = cfg.get('projects', {})
proj = projects.get('/home/node', {})
proj['hasTrustDialogAccepted'] = True
projects['/home/node'] = proj
cfg['projects'] = projects
json.dump(cfg, open(path, 'w'), indent=2)
"

# ─── Build channel flags ───
CHANNEL_FLAGS=""

# Install and configure Telegram plugin if token is provided
if [ -n "$TELEGRAM_BOT_TOKEN" ]; then
    if ! claude plugin list 2>/dev/null | grep -q 'telegram@claude-plugins-official'; then
        echo "Installing Telegram plugin..."
        claude plugin install telegram@claude-plugins-official --scope user 2>&1 || true
    fi
    mkdir -p ~/.claude/channels/telegram
    echo "TELEGRAM_BOT_TOKEN=$TELEGRAM_BOT_TOKEN" > ~/.claude/channels/telegram/.env
    chmod 600 ~/.claude/channels/telegram/.env
    CHANNEL_FLAGS="$CHANNEL_FLAGS --channels plugin:telegram@claude-plugins-official"
fi

# Install and configure Discord plugin if token is provided
if [ -n "$DISCORD_BOT_TOKEN" ]; then
    if ! claude plugin list 2>/dev/null | grep -q 'discord@claude-plugins-official'; then
        echo "Installing Discord plugin..."
        claude plugin install discord@claude-plugins-official --scope user 2>&1 || true
    fi
    mkdir -p ~/.claude/channels/discord
    echo "DISCORD_BOT_TOKEN=$DISCORD_BOT_TOKEN" > ~/.claude/channels/discord/.env
    chmod 600 ~/.claude/channels/discord/.env
    CHANNEL_FLAGS="$CHANNEL_FLAGS --channels plugin:discord@claude-plugins-official"
fi

# ─── Start Claude Code inside tmux ───
tmux new-session -d -s "$AGENT_NAME" "claude \
    $CHANNEL_FLAGS \
    --permission-mode bypassPermissions \
    --model $AGENT_MODEL \
    --name $AGENT_NAME"

# Keep container running
exec sleep infinity
