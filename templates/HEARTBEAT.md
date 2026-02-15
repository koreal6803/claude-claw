# Heartbeat

Periodic tasks to check at session start. Mark completed with date.

## Every Session

- [ ] Read recent daily logs for continuity
- [ ] Check if any follow-ups from last session are due
- [ ] Write session summary to today's daily log before ending

## Weekly (check each Monday, or after 7+ daily logs accumulate)

- [ ] Consolidate daily logs into MEMORY.md — extract patterns, discard noise
- [ ] Review MEMORY.md for stale or outdated information
- [ ] Review USER.md — is it still accurate?
- [ ] Review TOOLS.md — any environment changes?
- [ ] Archive old daily logs (>30 days) to `.claude/memory/archive/`

## On Events

- **Major decision made** → Record in daily log with rationale
- **New user preference discovered** → Update USER.md
- **Environment change** → Update TOOLS.md
- **Recurring problem** → Add to MEMORY.md with solution
- **Project milestone** → Note in daily log, update Current Focus in USER.md

## Last Checked

- Weekly review: (date)
- Memory consolidation: (date)
