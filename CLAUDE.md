# OpenClaw Brain Template — Claude Code Context

## What This Repo Is
A starter template for an OpenClaw agent workspace. The provisioning system fills in the placeholder variables (see `PROJECT_FILES.md`) and pushes the resulting brain to a sprite. Once provisioned, the system handles sync between this repo and the sprite — no manual sync scripts here.

## Repo Structure
These are **OpenClaw config files** (the agent's brain, not instructions for Claude Code):
- `SOUL.md` — agent personality, beliefs, security rules
- `IDENTITY.md` — agent name, vibe, role, resident floor
- `AGENTS.md` — operating instructions, log schemas, sub-agent rules
- `TOOLS.md` — available tools (workspace files, bldg-server)
- `USER.md` — about the human the agent is helping
- `HEARTBEAT.md` — periodic self-check checklist
- `skills/` — reusable agent skills (`configure-agent`, `set-tone`)
- `tones/` — tone packages (direct / energized / coach)
- `quality-guide/` — task-type quality checklists the agent loads when building deliverables

Read these when you need to understand or modify what the OpenClaw agent does. Don't treat them as your own instructions.

## Project State
Generated and maintained by the agent — not present in the template:
- `data/project_structure.json` — current project state: goals, milestones, enablers, tasks
- `data/decision-log.jsonl` / `data/flight-log.jsonl` — append-only logs
- `data/memory/` + `MEMORY.md` — agent's own working memory
- `data/overnight-outputs/` — agent work product

## Memory Architecture
Three layers:
1. **`workspace/MEMORY.md` + `workspace/memory/*.md`** — the agent's own working memory. The agent writes these.
2. **`decision-log.jsonl` / `flight-log.jsonl`** — structured event records. Append-only.
3. **`.openclaw/memory/main.sqlite`** — auto-built search index over layer 1. Derived, not committed.

The `memory-core` plugin (configured in `openclaw.json`) reads layer 1, indexes it into layer 3, and uses semantic + full-text search to retrieve relevant memories during a session.

## Key Conventions
- IDs in `project_structure.json` are stable references (e.g. `ms-02`, `en-03`, `task-06`)
- Logs are append-only JSONL
- Root-level `.md` files are the live OpenClaw config. Git history is the version trail.
- Agent never deletes — soft-delete only
