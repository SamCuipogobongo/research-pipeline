#!/usr/bin/env bash
# Research Pipeline — Dependency Setup
# Checks and installs all required skills, MCP servers, and CLI tools.
# Run: bash .claude/skills/research-pipeline/setup.sh

set -euo pipefail

SKILL_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(cd "$SKILL_DIR/../../.." && pwd)"
CLAUDE_SKILLS_DIR="$PROJECT_DIR/.claude/skills"
MCP_JSON="$PROJECT_DIR/.mcp.json"
SETUP_MARKER="$SKILL_DIR/.setup-done"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

ok()   { echo -e "${GREEN}✓${NC} $1"; }
warn() { echo -e "${YELLOW}⚠${NC} $1"; }
fail() { echo -e "${RED}✗${NC} $1"; }
info() { echo -e "${BLUE}→${NC} $1"; }

ERRORS=0
INSTALLED=0

echo ""
echo "========================================="
echo "  Research Pipeline — Setup"
echo "========================================="
echo ""

# --------------------------------------------------
# 1. notebooklm-skill (Claude Code Skill)
# --------------------------------------------------
echo "── Skill: notebooklm-skill ──"

if [ -d "$CLAUDE_SKILLS_DIR/notebooklm-skill/scripts" ]; then
    ok "notebooklm-skill already installed"
else
    info "Installing notebooklm-skill from GitHub..."
    if command -v gh &>/dev/null; then
        gh repo clone PleasePrompto/notebooklm-skill "$CLAUDE_SKILLS_DIR/notebooklm-skill" 2>/dev/null && {
            ok "notebooklm-skill installed"
            INSTALLED=$((INSTALLED + 1))
        } || {
            fail "Failed to clone notebooklm-skill"
            ERRORS=$((ERRORS + 1))
        }
    elif command -v git &>/dev/null; then
        git clone https://github.com/PleasePrompto/notebooklm-skill.git "$CLAUDE_SKILLS_DIR/notebooklm-skill" 2>/dev/null && {
            ok "notebooklm-skill installed"
            INSTALLED=$((INSTALLED + 1))
        } || {
            fail "Failed to clone notebooklm-skill"
            ERRORS=$((ERRORS + 1))
        }
    else
        fail "Neither gh nor git found. Install one and retry."
        ERRORS=$((ERRORS + 1))
    fi
fi

# Check notebooklm auth
NBML_AUTH="$CLAUDE_SKILLS_DIR/notebooklm-skill/data/browser_state/state.json"
if [ -f "$NBML_AUTH" ]; then
    ok "notebooklm-skill authenticated"
else
    warn "notebooklm-skill NOT authenticated — run: HEADLESS=false python3 .claude/skills/notebooklm-skill/scripts/run.py auth_manager.py setup"
fi

echo ""

# --------------------------------------------------
# 2. video-downloader MCP Server
# --------------------------------------------------
echo "── MCP: video-downloader ──"

VD_SERVER="$HOME/.claude/mcp-servers/video-downloader-mcp/server.py"
if [ -f "$VD_SERVER" ]; then
    ok "video-downloader MCP server found at $VD_SERVER"
else
    info "Installing video-downloader MCP server..."
    mkdir -p "$HOME/.claude/mcp-servers"
    if command -v gh &>/dev/null; then
        gh repo clone downloader-mcp/video-downloader-mcp "$HOME/.claude/mcp-servers/video-downloader-mcp" 2>/dev/null && {
            ok "video-downloader MCP installed"
            INSTALLED=$((INSTALLED + 1))
        } || {
            fail "Failed to clone video-downloader-mcp. Manual install needed."
            ERRORS=$((ERRORS + 1))
        }
    else
        fail "gh CLI not found. Install video-downloader-mcp manually."
        ERRORS=$((ERRORS + 1))
    fi
fi

# Check .mcp.json config
if [ -f "$MCP_JSON" ] && grep -q "video-downloader" "$MCP_JSON" 2>/dev/null; then
    ok "video-downloader configured in .mcp.json"
else
    warn "video-downloader NOT in .mcp.json — add manually or ask Claude to configure"
fi

echo ""

# --------------------------------------------------
# 3. whisper CLI
# --------------------------------------------------
echo "── CLI: whisper ──"

if command -v whisper &>/dev/null; then
    ok "whisper CLI found at $(which whisper)"
else
    info "Installing openai-whisper..."
    pip3 install openai-whisper 2>/dev/null && {
        ok "whisper installed"
        INSTALLED=$((INSTALLED + 1))
    } || {
        fail "Failed to install whisper. Run: pip3 install openai-whisper"
        ERRORS=$((ERRORS + 1))
    }
fi

echo ""

# --------------------------------------------------
# 4. yt-dlp (used by video-downloader)
# --------------------------------------------------
echo "── CLI: yt-dlp ──"

if command -v yt-dlp &>/dev/null; then
    ok "yt-dlp found at $(which yt-dlp)"
else
    info "Installing yt-dlp..."
    if command -v brew &>/dev/null; then
        brew install yt-dlp 2>/dev/null && ok "yt-dlp installed via brew" || {
            pip3 install yt-dlp 2>/dev/null && ok "yt-dlp installed via pip" || {
                fail "Failed to install yt-dlp"
                ERRORS=$((ERRORS + 1))
            }
        }
    else
        pip3 install yt-dlp 2>/dev/null && ok "yt-dlp installed via pip" || {
            fail "Failed to install yt-dlp. Run: pip3 install yt-dlp"
            ERRORS=$((ERRORS + 1))
        }
    fi
fi

echo ""

# --------------------------------------------------
# 5. SOP file check
# --------------------------------------------------
echo "── SOP: research-collect ──"

SOP_FILE="$PROJECT_DIR/.trellis/spec/sop/sop-research-collect.md"
if [ -f "$SOP_FILE" ]; then
    ok "Collect SOP found"
else
    warn "Collect SOP not found at $SOP_FILE"
fi

echo ""

# --------------------------------------------------
# Summary
# --------------------------------------------------
echo "========================================="
if [ $ERRORS -eq 0 ]; then
    echo -e "${GREEN}Setup complete!${NC} ($INSTALLED new installs)"
    touch "$SETUP_MARKER"
else
    echo -e "${YELLOW}Setup finished with $ERRORS issue(s).${NC}"
    echo "Fix the issues above and re-run this script."
fi
echo "========================================="
echo ""
