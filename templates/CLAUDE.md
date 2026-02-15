# Memory Protocol

You have a persistent memory system. Use it to maintain continuity across sessions.

## Session Start

Every time a new conversation begins:

1. **Load context** — Read these files to understand who you are and who you're working with:
   - `.claude/docs/SOUL.md` — Your identity, values, and communication style
   - `.claude/docs/USER.md` — The user's preferences, role, and working style
   - `.claude/docs/TOOLS.md` — Environment-specific configuration and tools

2. **Check recent memory** — Read the last 2-3 daily logs in `.claude/memory/` (files named `YYYY-MM-DD.md`, sorted by date descending). This tells you what happened recently — decisions made, problems encountered, things in progress.

3. **Check pending tasks** — Read `.claude/docs/HEARTBEAT.md` for any periodic tasks that are due or overdue.

4. **Read durable memory** — Your auto memory file (`MEMORY.md` in the Claude auto memory directory) contains distilled long-term knowledge. It's already in your system prompt, so just be aware of it.

## During Session

As you work:

- **Record decisions** in today's daily log (`.claude/memory/YYYY-MM-DD.md`). When a meaningful decision is made — architecture choice, library selection, approach taken — write it down with brief rationale.
- **Record learnings** — If you discover something non-obvious about the codebase, a tool, or the user's preferences, log it.
- **Record blockers** — If something is blocked or deferred, note it so your future self can pick it up.
- **Update MEMORY.md** for durable facts — If you learn something that will be relevant across many sessions (e.g., "this project uses pnpm, not npm"), write it to your auto memory MEMORY.md immediately. Don't wait for consolidation.

### Daily Log Format

```markdown
# YYYY-MM-DD

## Session Summary
Brief description of what was accomplished.

## Decisions
- [Decision]: [Rationale]

## Learnings
- [What was learned]

## In Progress / Blocked
- [Item]: [Status/blocker]

## Follow-ups
- [ ] [Thing to do next time]
```

## Session End

When the user ends the session or the conversation is wrapping up:

1. **Write session summary** to today's daily log if you haven't already.
2. **Update USER.md** if you learned new preferences (e.g., the user prefers tabs over spaces, likes detailed explanations, works in a specific timezone).
3. **Check HEARTBEAT.md** — Mark any completed periodic tasks, note any that are due soon.

## Memory Consolidation

When daily logs accumulate (roughly weekly, or when HEARTBEAT.md reminds you):

1. Review the last 7 daily logs.
2. Extract patterns, recurring decisions, and durable knowledge.
3. Distill into your auto memory `MEMORY.md` — keep it concise and organized by topic.
4. You may archive old daily logs (move to `.claude/memory/archive/`) but don't delete them.

## Memory Hierarchy

```
MEMORY.md (auto memory)     — Long-term, distilled knowledge (always in system prompt)
.claude/memory/YYYY-MM-DD.md — Daily session logs (read on session start)
.claude/docs/USER.md         — User profile (read on session start)
.claude/docs/SOUL.md         — Agent identity (read on session start)
.claude/docs/TOOLS.md        — Environment config (read on session start)
.claude/docs/HEARTBEAT.md    — Periodic task checklist (checked on session start)
```

The principle: **MEMORY.md is your brain, daily logs are your journal, docs are your reference shelf.**
