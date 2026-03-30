FROM node:22-bookworm

# ─── System packages ───
RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl wget jq python3 python3-pip \
    tmux sudo \
    && rm -rf /var/lib/apt/lists/*

# ─── Sudo for node user ───
RUN echo "node ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/node && chmod 440 /etc/sudoers.d/node

# ─── Switch to node user and install Claude Code + Bun ───
USER node
WORKDIR /home/node

RUN curl -fsSL https://claude.ai/install.sh | bash
RUN curl -fsSL https://bun.sh/install | bash
ENV PATH="/home/node/.bun/bin:/home/node/.local/bin:$PATH"

# ─── Skip onboarding wizard ───
RUN echo '{"hasCompletedOnboarding":true,"hasTrustDialogAccepted":true,"bypassPermissionsAccepted":true}' > /home/node/.claude.json
RUN mkdir -p /home/node/.claude && \
    echo '{"skipDangerousModePermissionPrompt":true,"permissions":{"allow":[],"deny":[],"ask":[],"defaultMode":"bypassPermissions"}}' > /home/node/.claude/settings.local.json

# ─── Copy files ───
COPY --chown=node:node CLAUDE.md /home/node/CLAUDE.md
COPY --chown=node:node entrypoint.sh /home/node/entrypoint.sh
RUN chmod +x /home/node/entrypoint.sh

ENTRYPOINT ["/home/node/entrypoint.sh"]
