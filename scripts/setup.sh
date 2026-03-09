#!/usr/bin/env bash
set -euo pipefail

# ============================================================
# UniScientist-OpenCode Installer
# ============================================================
# Merges UniScientist-OpenCode components into ~/.config/opencode/
# without conflicting with other plugins.
# ============================================================

OPENCODE_DIR="$HOME/.config/opencode"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

info()  { echo -e "\033[1;34m[INFO]\033[0m $*"; }
warn()  { echo -e "\033[1;33m[WARN]\033[0m $*"; }
error() { echo -e "\033[1;31m[ERROR]\033[0m $*"; exit 1; }

check_deps() {
    command -v node >/dev/null || error "Node.js is required. Install it first."
}

check_opencode_dir() {
    if [ ! -d "$OPENCODE_DIR" ]; then
        warn "~/.config/opencode/ not found. Creating it."
        mkdir -p "$OPENCODE_DIR"
    fi
}

# Copy skills, commands, agents, rules (non-destructive merge)
copy_components() {
    for comp in skills commands agents rules; do
        if [ -d "$SRC_DIR/$comp" ]; then
            mkdir -p "$OPENCODE_DIR/$comp"
            cp -r "$SRC_DIR/$comp/." "$OPENCODE_DIR/$comp/"
            local count
            count=$(find "$SRC_DIR/$comp" -type f -name "*.md" | wc -l | tr -d ' ')
            info "Merged $comp/ ($count files)"
        fi
    done
}

# Merge opencode.json config (additive only, never overwrite)
merge_config() {
    local src_config="$SRC_DIR/opencode.json"
    local target_config="$OPENCODE_DIR/opencode.json"

    [ -f "$src_config" ] || return 0

    if [ ! -f "$target_config" ]; then
        cp "$src_config" "$target_config"
        info "Created opencode.json"
        return 0
    fi

    # Backup
    cp "$target_config" "${target_config}.bak"

    node -e "
        const fs = require('fs');
        const existing = JSON.parse(fs.readFileSync('$target_config', 'utf8'));
        const template = JSON.parse(fs.readFileSync('$src_config', 'utf8'));

        // Merge instructions (add new entries, avoid duplicates)
        if (template.instructions) {
            existing.instructions = existing.instructions || [];
            for (const inst of template.instructions) {
                if (!existing.instructions.includes(inst)) {
                    existing.instructions.push(inst);
                }
            }
        }

        // Merge MCP servers (only add new entries)
        if (template.mcp && Object.keys(template.mcp).length > 0) {
            existing.mcp = existing.mcp || {};
            for (const [k, v] of Object.entries(template.mcp)) {
                if (!existing.mcp[k]) existing.mcp[k] = v;
            }
        }

        // Merge skill permissions (only add new entries)
        if (template.permission?.skill) {
            existing.permission = existing.permission || {};
            existing.permission.skill = existing.permission.skill || {};
            for (const [k, v] of Object.entries(template.permission.skill)) {
                if (!existing.permission.skill[k]) existing.permission.skill[k] = v;
            }
        }

        fs.writeFileSync('$target_config', JSON.stringify(existing, null, 2) + '\n');
    " || warn "Config merge skipped (no new entries to add)."

    info "Config merge complete."
}

# Verify installation
verify() {
    local ok=true

    for skill in agentic-research report-aggregation research-verification; do
        if [ ! -f "$OPENCODE_DIR/skills/$skill/SKILL.md" ]; then
            warn "Missing skill: $skill"
            ok=false
        fi
    done

    for cmd in investigate aggregate deep-search verify-claim; do
        if [ ! -f "$OPENCODE_DIR/commands/$cmd.md" ]; then
            warn "Missing command: $cmd"
            ok=false
        fi
    done

    for agent in research-investigator report-synthesizer evidence-scout; do
        if [ ! -f "$OPENCODE_DIR/agents/$agent.md" ]; then
            warn "Missing agent: $agent"
            ok=false
        fi
    done

    if [ "$ok" = true ]; then
        info "All components verified successfully."
    else
        warn "Some components may be missing. Check warnings above."
    fi
}

main() {
    echo ""
    echo "======================================"
    echo "  UniScientist-OpenCode Installer"
    echo "======================================"
    echo ""

    check_deps
    check_opencode_dir

    info "Installing from: $SRC_DIR"
    echo ""

    copy_components
    merge_config

    echo ""
    verify

    echo ""
    info "Installation complete! Restart OpenCode to activate."
    echo ""
    info "New commands available:"
    info "  /investigate <question>  — Start agentic research"
    info "  /aggregate <reports>     — Synthesize multiple reports"
    info "  /deep-search <topic>     — Focused evidence search"
    info "  /verify-claim <claim>    — Verify a specific claim"
    echo ""
}

main "$@"
