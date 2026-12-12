#!/bin/bash

function install_agents() {
    local REPO=${1:-~/dotfiles-agents}

    mkdir -p ~/.agents/skills
    mkdir -p ~/.copilot
    mkdir -p ~/.claude/skills

    ln -sfn $REPO/AGENTS.md ~/.agents/AGENTS.md
    ln -sfn $REPO/AGENTS.md ~/.copilot/copilot-instructions.md
    ln -sfn $REPO/AGENTS.md ~/.claude/CLAUDE.md

    local SKILL_DIR
    for SKILL_DIR in $REPO/skills/*/; do
        local SKILL=$(basename $SKILL_DIR)
        ln -sfn $REPO/skills/$SKILL ~/.agents/skills/$SKILL
        ln -sfn $REPO/skills/$SKILL ~/.claude/skills/$SKILL
    done
}

install_agents $1
