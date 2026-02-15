#!/usr/bin/env bash
set -euo pipefail

# claude-claw setup script
# Installs persistent memory files into a target project for Claude Code.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATES_DIR="$SCRIPT_DIR/templates"

# Target directory: argument or current directory
TARGET_DIR="${1:-.}"
TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"

echo "🦞 claude-claw setup"
echo "   Target: $TARGET_DIR"
echo ""

# Verify templates exist
if [ ! -d "$TEMPLATES_DIR" ]; then
    echo "Error: templates/ directory not found at $TEMPLATES_DIR"
    exit 1
fi

# --- 1. Create .claude/docs/ ---
DOCS_DIR="$TARGET_DIR/.claude/docs"
mkdir -p "$DOCS_DIR"
echo "✓ Created $DOCS_DIR"

# --- 2. Copy doc templates (SOUL, TOOLS, USER, HEARTBEAT) ---
for file in SOUL.md TOOLS.md USER.md HEARTBEAT.md; do
    dest="$DOCS_DIR/$file"
    if [ -f "$dest" ]; then
        echo "  ⏭ $file already exists, skipping"
    else
        cp "$TEMPLATES_DIR/$file" "$dest"
        echo "  ✓ Copied $file"
    fi
done

# --- 3. Create .claude/memory/ ---
MEMORY_DIR="$TARGET_DIR/.claude/memory"
mkdir -p "$MEMORY_DIR"
echo "✓ Created $MEMORY_DIR"

# --- 4. Handle CLAUDE.md ---
CLAUDE_MD="$TARGET_DIR/CLAUDE.md"
MARKER="# Memory Protocol"

if [ -f "$CLAUDE_MD" ]; then
    # Check if Memory Protocol is already present
    if grep -qF "$MARKER" "$CLAUDE_MD"; then
        echo "✓ CLAUDE.md already contains Memory Protocol, skipping"
    else
        echo "" >> "$CLAUDE_MD"
        echo "---" >> "$CLAUDE_MD"
        echo "" >> "$CLAUDE_MD"
        cat "$TEMPLATES_DIR/CLAUDE.md" >> "$CLAUDE_MD"
        echo "✓ Appended Memory Protocol to existing CLAUDE.md"
    fi
else
    cp "$TEMPLATES_DIR/CLAUDE.md" "$CLAUDE_MD"
    echo "✓ Created CLAUDE.md with Memory Protocol"
fi

# --- 5. Create today's first daily log ---
TODAY="$(date +%Y-%m-%d)"
LOG_FILE="$MEMORY_DIR/$TODAY.md"

if [ -f "$LOG_FILE" ]; then
    echo "✓ Today's log ($TODAY.md) already exists"
else
    cat > "$LOG_FILE" << EOF
# $TODAY

## Session Summary
claude-claw installed. First session with persistent memory.

## Decisions
- Installed claude-claw memory system

## Learnings
- (to be filled during session)

## In Progress / Blocked
- (none yet)

## Follow-ups
- [ ] Fill in USER.md with user details
- [ ] Fill in TOOLS.md with environment info
- [ ] Review SOUL.md and customize if needed
EOF
    echo "✓ Created today's daily log: $TODAY.md"
fi

# --- 6. Detect environment and populate TOOLS.md basics ---
TOOLS_FILE="$DOCS_DIR/TOOLS.md"
# Only auto-populate if the file still has the placeholder text
if grep -q "(detected by setup.sh or fill in manually)" "$TOOLS_FILE" 2>/dev/null; then
    OS_NAME="$(uname -s)"
    case "$OS_NAME" in
        Darwin) OS_DISPLAY="macOS ($(sw_vers -productVersion 2>/dev/null || echo 'unknown version'))" ;;
        Linux)  OS_DISPLAY="Linux ($(uname -r))" ;;
        *)      OS_DISPLAY="$OS_NAME" ;;
    esac

    SHELL_NAME="$(basename "${SHELL:-unknown}")"

    sed -i.bak "s|(detected by setup.sh or fill in manually)|$OS_DISPLAY|" "$TOOLS_FILE"
    sed -i.bak "s|(e.g., bash, zsh, fish)|$SHELL_NAME|" "$TOOLS_FILE"
    rm -f "$TOOLS_FILE.bak"
    echo "✓ Auto-detected OS ($OS_DISPLAY) and shell ($SHELL_NAME) in TOOLS.md"
fi

echo ""
echo "🦞 Done! Your Claude Code now has persistent memory."
echo ""
echo "   Files created:"
echo "   ├── CLAUDE.md              (Memory Protocol)"
echo "   ├── .claude/docs/SOUL.md   (Agent identity)"
echo "   ├── .claude/docs/TOOLS.md  (Environment config)"
echo "   ├── .claude/docs/USER.md   (User profile)"
echo "   ├── .claude/docs/HEARTBEAT.md (Periodic tasks)"
echo "   └── .claude/memory/$TODAY.md  (Today's log)"
echo ""
echo "   Start a Claude Code session in this project to activate memory."
