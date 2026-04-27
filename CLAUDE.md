# OpenClaw Brain Template — Claude Code Context

## What This Repo Is
A starter template for an OpenClaw agent workspace. Fork it, fill in your project's identity and config, point it at your sprite, and you have a versioned brain for an AI co-founder.

Read **`PROJECT_FILES.md`** first — it lists every file you must customize before this template is yours.

## Repo Structure
These are **OpenClaw config files** (the agent's brain, not instructions for Claude Code):
- `SOUL.md` — agent personality, beliefs, security rules
- `IDENTITY.md` — agent name, vibe, avatar
- `AGENTS.md` — operating instructions for the agent
- `TOOLS.md` — available tools
- `USER.md` — how the agent should treat its user
- `HEARTBEAT.md` — periodic self-check checklist
- `skills/` — reusable agent skills (`configure-agent`, `set-tone`)
- `tones/` — tone packages (direct / energized / coach)
- `quality-guide/` — task-type quality checklists the agent loads when building deliverables

Read these when you need to understand or modify what the OpenClaw agent does. Don't treat them as your own instructions.

## Project State
Generated and maintained by the agent — not present in the template:
- `data/project_structure.json` — current project state: goals, milestones, enablers, tasks
- `data/decision-log.jsonl` / `data/flight-log.jsonl` — append-only logs pulled from the sprite
- `data/memory/` — agent's own working memory
- `data/overnight-outputs/` — agent work product

## Sync Flow
The sprite is the live agent. This repo is the version-controlled mirror. Two scripts move state between them — never edit by hand without going through this:

- **`sync.sh`** — pull only. Pulls everything from sprite into `data/`. Configs go to `data/staging/` for diff against repo root copies. Read the DIFFS section at the end to see what diverged.
- **`push.sh`** — deploy local configs to sprite. Run only after reviewing diffs and merging on the local side. Overwrites whatever's on the sprite.

**Critical:** the agent edits things on the sprite and you may edit the same files locally via Claude Code. Neither side wins automatically. Always sync → review diffs → merge → push.

Both scripts read `SPRITE` from env or fall back to a placeholder — set the sprite ID in the script or export it before running. See `PROJECT_FILES.md`.

## Memory Architecture
Three layers:
1. **`workspace/MEMORY.md` + `workspace/memory/*.md`** — the agent's own working memory. The agent writes these. Pulled into `data/memory/`.
2. **`decision-log.jsonl` / `flight-log.jsonl`** — structured event records. Append-only.
3. **`.openclaw/memory/main.sqlite`** — auto-built search index over layer 1. Derived, not backed up.

The `memory-core` plugin (configured in `openclaw.json`) reads layer 1, indexes it into layer 3, and uses semantic + full-text search to retrieve relevant memories during a session.

## Key Conventions
- IDs in `project_structure.json` are stable references (e.g. `ms-02`, `en-03`, `task-06`)
- Logs are append-only JSONL
- Root-level `.md` files are the live OpenClaw config. Git history is the version trail.
- Agent never deletes — soft-delete only
