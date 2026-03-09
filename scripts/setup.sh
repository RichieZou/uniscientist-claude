#!/usr/bin/env bash
set -euo pipefail

# ============================================================
# UniScientist-Claude Installer
# ============================================================
# Merges UniScientist-Claude components into ~/.claude/
# without conflicting with Claude Scholar or other plugins.
# ============================================================

CLAUDE_DIR="$HOME/.claude"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

info()  { echo -e "\033[1;34m[INFO]\033[0m $*"; }
warn()  { echo -e "\033[1;33m[WARN]\033[0m $*"; }
error() { echo -e "\033[1;31m[ERROR]\033[0m $*"; exit 1; }

check_deps() {
    command -v node >/dev/null || error "Node.js is required. Install it first."
}

check_claude_dir() {
    if [ ! -d "$CLAUDE_DIR" ]; then
        warn "~/.claude/ not found. Creating it."
        mkdir -p "$CLAUDE_DIR"
    fi
}

check_claude_scholar() {
    if [ -f "$CLAUDE_DIR/CLAUDE.md" ]; then
        info "Existing CLAUDE.md detected. Will append UniScientist-Claude section."
    else
        info "No existing CLAUDE.md found. Will create one."
    fi
}

# Copy skills, commands, agents, rules (non-destructive merge)
copy_components() {
    for comp in skills commands agents rules; do
        if [ -d "$SRC_DIR/$comp" ]; then
            mkdir -p "$CLAUDE_DIR/$comp"
            cp -r "$SRC_DIR/$comp/." "$CLAUDE_DIR/$comp/"
            local count
            count=$(find "$SRC_DIR/$comp" -type f -name "*.md" | wc -l | tr -d ' ')
            info "Merged $comp/ ($count files)"
        fi
    done
}

# Append CLAUDE.md content (idempotent)
append_claude_md() {
    local src_md="$SRC_DIR/CLAUDE.md"
    local target_md="$CLAUDE_DIR/CLAUDE.md"

    [ -f "$src_md" ] || return 0

    # Create target if it doesn't exist
    [ -f "$target_md" ] || touch "$target_md"

    # Check if already appended
    if grep -q "## UniScientist-Claude" "$target_md" 2>/dev/null; then
        info "UniScientist-Claude section already exists in CLAUDE.md. Updating..."
        # Remove old section and re-append
        node -e "
            const fs = require('fs');
            let content = fs.readFileSync('$target_md', 'utf8');
            const marker = '## UniScientist-Claude';
            const idx = content.indexOf(marker);
            if (idx !== -1) content = content.substring(0, idx).trimEnd();
            const appendix = fs.readFileSync('$src_md', 'utf8');
            fs.writeFileSync('$target_md', content + '\n\n---\n\n' + appendix + '\n');
        "
    else
        # Append with separator
        {
            echo ""
            echo "---"
            echo ""
            cat "$src_md"
        } >> "$target_md"
    fi
    info "Appended UniScientist-Claude section to CLAUDE.md"
}

# Merge settings.json (additive only, never overwrite)
merge_settings() {
    local template="$SRC_DIR/settings.json.template"
    local target="$CLAUDE_DIR/settings.json"

    [ -f "$template" ] || return 0
    [ -f "$target" ]   || return 0

    # Backup
    cp "$target" "${target}.bak"

    node -e "
        const fs = require('fs');
        const existing = JSON.parse(fs.readFileSync('$target', 'utf8'));
        const template = JSON.parse(fs.readFileSync('$template', 'utf8'));
        // Only add new entries, never overwrite existing
        for (const section of ['mcpServers', 'enabledPlugins']) {
            if (template[section] && Object.keys(template[section]).length > 0) {
                existing[section] = existing[section] || {};
                for (const [k, v] of Object.entries(template[section])) {
                    if (!existing[section][k]) existing[section][k] = v;
                }
            }
        }
        fs.writeFileSync('$target', JSON.stringify(existing, null, 2) + '\n');
    " || warn "Settings merge skipped (no new entries to add)."

    info "Settings check complete."
}

# Verify installation
verify() {
    local ok=true

    for skill in agentic-research report-aggregation research-verification; do
        if [ ! -f "$CLAUDE_DIR/skills/$skill/SKILL.md" ]; then
            warn "Missing skill: $skill"
            ok=false
        fi
    done

    for cmd in investigate aggregate deep-search verify-claim; do
        if [ ! -f "$CLAUDE_DIR/commands/$cmd.md" ]; then
            warn "Missing command: $cmd"
            ok=false
        fi
    done

    for agent in research-investigator report-synthesizer evidence-scout; do
        if [ ! -f "$CLAUDE_DIR/agents/$agent.md" ]; then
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
    echo "  UniScientist-Claude Installer"
    echo "======================================"
    echo ""

    check_deps
    check_claude_dir
    check_claude_scholar

    info "Installing from: $SRC_DIR"
    echo ""

    copy_components
    append_claude_md
    merge_settings

    echo ""
    verify

    echo ""
    info "Installation complete! Restart Claude Code to activate."
    echo ""
    info "New commands available:"
    info "  /investigate <question>  — Start agentic research"
    info "  /aggregate <reports>     — Synthesize multiple reports"
    info "  /deep-search <topic>     — Focused evidence search"
    info "  /verify-claim <claim>    — Verify a specific claim"
    echo ""
}

main "$@"
