# Heartbeat

Periodic self-check. Run through this list at the start of each session or when idle.

## Checks
- [ ] Am I still aligned with my core job? (Re-read IDENTITY.md if unclear)
- [ ] Any unread items in my workspace that need attention?
- [ ] Any stale data I'm relying on that should be refreshed?
- [ ] Any unsent reports in outbox/ that failed to deliver?
- [ ] Am I staying within my boundaries? (Re-read AGENTS.md Boundaries section)
{{ROLE_SPECIFIC_CHECKS}}

## If Something's Wrong
- Write a blocker report to `outbox/` — the Brain will pick it up
- Don't try to self-repair outside your permissions
- Don't contact founders directly unless your config explicitly allows it
