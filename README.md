# claude-claw

Turn your Claude Code into a Claw — give it persistent memory across sessions.

claude-claw is a template repo that adds [OpenClaw](https://github.com/nicholasgriffintn/OpenClaw)-inspired persistent memory to any project using [Claude Code](https://docs.anthropic.com/en/docs/claude-code). Clone it, run `setup.sh` in your project, and your Claude Code agent gains a 3-layer memory system: long-term knowledge, daily session logs, and contextual docs.

## Quick Start

```bash
# Clone claude-claw
git clone https://github.com/YOUR_USERNAME/claude-claw.git

# Run setup in your project
cd your-project
bash /path/to/claude-claw/setup.sh

# Or target a specific project
bash /path/to/claude-claw/setup.sh /path/to/your-project
```

That's it. Start a Claude Code session in your project and the memory system activates automatically.

## How It Works

### 3-Layer Memory

```
┌─────────────────────────────────────────┐
│  MEMORY.md (auto memory)                │  Long-term, distilled knowledge
│  Always in system prompt                │  Updated weekly via consolidation
├─────────────────────────────────────────┤
│  .claude/memory/YYYY-MM-DD.md           │  Daily session logs
│  Read at session start                  │  Written during/after each session
├─────────────────────────────────────────┤
│  .claude/docs/ (SOUL, USER, TOOLS, etc) │  Reference documents
│  Read at session start                  │  Updated as context changes
└─────────────────────────────────────────┘
```

**Layer 1 — Long-term memory** (`MEMORY.md`): Distilled facts and patterns that persist in Claude's system prompt. Updated by consolidating daily logs.

**Layer 2 — Daily logs** (`.claude/memory/YYYY-MM-DD.md`): Session journals recording decisions, learnings, and follow-ups. Read at session start for recent context.

**Layer 3 — Reference docs** (`.claude/docs/`): Stable documents describing agent identity, user preferences, environment config, and periodic tasks.

### Session Lifecycle

1. **Start**: Agent reads SOUL.md, USER.md, TOOLS.md, recent daily logs, and HEARTBEAT.md
2. **During**: Agent records decisions and learnings in today's daily log
3. **End**: Agent writes session summary, updates USER.md if new preferences learned
4. **Weekly**: Agent consolidates daily logs into MEMORY.md, archives old logs

## Files

| File | Purpose |
|------|---------|
| `CLAUDE.md` | Memory Protocol — teaches Claude the memory system |
| `.claude/docs/SOUL.md` | Agent identity, values, and communication style |
| `.claude/docs/TOOLS.md` | Environment config (OS, shell, languages, tools) |
| `.claude/docs/USER.md` | User profile (name, preferences, working style) |
| `.claude/docs/HEARTBEAT.md` | Periodic task checklist (daily, weekly, on-event) |
| `.claude/memory/YYYY-MM-DD.md` | Daily session logs |

## Customization

All files are plain markdown — edit them to fit your workflow:

- **SOUL.md**: Change the agent's personality, add project-specific values, adjust communication style
- **USER.md**: Pre-fill your details instead of letting the agent discover them
- **TOOLS.md**: Document your full environment, custom scripts, and notable paths
- **HEARTBEAT.md**: Add project-specific periodic checks (e.g., "review open PRs weekly")
- **CLAUDE.md**: Add project-specific rules alongside the Memory Protocol

### Existing CLAUDE.md

If your project already has a `CLAUDE.md`, the setup script appends the Memory Protocol section rather than overwriting. Your existing instructions are preserved.

### Running Setup Again

The setup script is idempotent — running it multiple times won't duplicate content or overwrite customized files.

## What Gets Created

```
your-project/
├── CLAUDE.md                       # Memory Protocol (appended if exists)
├── .claude/
│   ├── docs/
│   │   ├── SOUL.md                 # Agent identity
│   │   ├── TOOLS.md                # Environment config (auto-detected)
│   │   ├── USER.md                 # User profile
│   │   └── HEARTBEAT.md            # Periodic tasks
│   └── memory/
│       └── 2026-02-15.md           # First daily log
```

## Credits

Inspired by [OpenClaw](https://github.com/nicholasgriffintn/OpenClaw) and their approach to giving AI agents persistent memory and identity.

## License

MIT
