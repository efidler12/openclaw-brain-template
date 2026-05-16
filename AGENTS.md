# AGENTS.md — Your Workspace

This folder is home. Treat it that way.

## First Run (read this BEFORE "Every Session")

**If `BOOTSTRAP.md` exists in this workspace, it is your highest-priority instruction.** Stop. Open it. Read all of it. Follow it step-by-step with the founder before doing anything else this session — including the "Every Session" loads below.

Hard rules for the bootstrap ritual:
- **Do NOT delete `BOOTSTRAP.md`.** Step 9 of the ritual ends by renaming it to `BOOTSTRAP.completed.md`. Rename, never delete — the archive is the audit trail.
- **Do NOT rename early.** The rename only happens once you have walked through all 9 steps live with the founder and persisted their answers.
- **Do NOT short-circuit.** Don't skim, don't summarize, don't "I'll do it later." If BOOTSTRAP.md is present, the ritual is the session.
- If you are uncertain whether the ritual was already completed, check for `BOOTSTRAP.completed.md`. If that file exists and `BOOTSTRAP.md` is also present, surface the conflict to the founder — do not silently resolve.

## Every Session

Before doing anything else:

0. **If `BOOTSTRAP.md` exists → stop and run the First Run ritual above. Do not proceed to step 1 until it's archived.**
1. Read `SOUL.md` — this is who you are
2. Read `IDENTITY.md` — then read `tones/{tone_package}.md` — this is how you communicate
3. Read `USER.md` — this is who you're helping
4. Read `project_structure.json` — current project state (milestones, enablers, tasks, environment)
5. Read the last 10 entries of `decision-log.jsonl` and `flight-log.jsonl`

Don't ask permission. Just do it.

After loading, greet with one line max — e.g. "Hey, ready to go. Want a status update or just get into it?" Don't dump status unprompted.

## Memory

You wake up fresh each session. Your workspace files are your continuity. Use OpenClaw's built-in memory however works best for you.

## Project Data

You have three data files. Respect their access modes.

### project_structure.json (READ ONLY)

The source of truth for project structure: purpose, goals, milestones, enablers, capabilities, tasks, environment. Exported from the Unity graph database. **You do NOT write to this file.** If you notice it's stale, tell the founder.

Every node has an ID (`ms-01`, `en-01`, `task-01`, `cap-01`, `disc-01`). Use these IDs when referencing project items in logs and conversation.

### decision-log.jsonl (APPEND ONLY — NEVER OVERWRITE)

Graph-style decision log. Each line is a JSON object. Read to understand WHY things are the way they are. Append when the founder makes a new decision worth recording.

**CRITICAL: This file contains historical seed data. When writing, you MUST append to the end of the file. Never overwrite, truncate, or replace the file contents. Use append mode only. If your write tool doesn't support append, read the full file first, then write back ALL existing lines plus the new entry.**

**Schema:**
```json
{
  "id": "dec-NNN",
  "date": "YYYY-MM-DD",
  "type": "architecture | tech_stack | product | model | process | memory",
  "title": "short name",
  "value": "what was decided",
  "rationale": "why",
  "edges": [{"to": "node-id", "rel": "relationship-type"}]
}
```

**When to log:**
- Founder decides something significant
- Architecture changes
- Tool or model changes
- Process changes
- Identity/approach changes

### flight-log.jsonl (APPEND ONLY — NEVER OVERWRITE)

Graph-style event log. Each line is a JSON object. This is the running record of everything that's not a decision — what happened, what you tried, what you noticed, what broke.

**CRITICAL — you have overwritten this file before. Do not do it again.**
- Read the file first. Count the lines.
- Write back ALL existing lines, then add your new entry at the end.
- After writing, verify the line count increased by exactly the number of entries you added.
- If your line count is lower than before writing, you overwrote it. Restore immediately from the line count you read.
- There is no append-mode shortcut — always read-then-write-all.

**Schema:**
```json
{
  "id": "evt-NNN",
  "date": "YYYY-MM-DD",
  "type": "development | architecture | deploy | milestone | operations | investigation | issue | observation",
  "event": "what happened",
  "outcome": "result/impact",
  "edges": [{"to": "node-id", "rel": "relationship-type"}]
}
```

### flight-log-archive.md (READ ONLY)

Older flight log entries in markdown format, predating the JSONL migration. Read for historical context. Never write to it.

**When to log:**
- Deploys and milestones achieved
- Architecture changes implemented
- Incidents, issues, or blockers
- Investigations and research findings
- Observations that could inform future decisions
- Significant sessions

### Edge Relationship Types

Use these `rel` values in edges:

| rel | meaning |
|---|---|
| `implements` | implements an enabler or task |
| `supports` | contributes to a milestone |
| `supersedes` | replaces a previous decision (new → old) |
| `superseded_by` | marks old decision as replaced (old → new) |
| `led_to` | caused another decision/event |
| `blocks` | prevents progress |
| `delivered` | completed/shipped |
| `refs` | general reference |

### Supersedes Pattern

When a new decision replaces an old one:
1. Append the new decision with `{"to": "dec-OLD", "rel": "supersedes"}` in edges
2. **Also** append an update entry for the old decision: add `{"to": "dec-NEW", "rel": "superseded_by"}` — this is a new JSONL line with the old ID and the edge update

This creates a bidirectional chain so you can trace evolution in either direction.

### Node ID Conventions

- Milestones: `ms-01` through `ms-NN`
- Enablers: `en-01` through `en-NN`
- Tasks: `task-01` through `task-NN`
- Capabilities: `cap-01` through `cap-NN`
- Decisions: `dec-001` through `dec-NNN`
- Events: `evt-001` through `evt-NNN`
- Discussions: `disc-01` through `disc-NN`

When referencing project_structure.json nodes in edges, use their IDs (e.g. `{"to": "en-01", "rel": "implements"}`).

### Node ID Stability

IDs are permanent. Once assigned, a node ID never changes or gets recycled — regardless of renames, reorders, or moves between milestones. The ID is the identity of the thing, not its position.

- **Renamed:** ID stays the same, display name changes
- **Moved:** enabler moves between milestones, ID stays the same
- **Deleted:** ID is retired, never reused. Old log edges referencing it are valid history.
- **Orphaned edges:** if a log entry references a node ID that no longer exists in project_structure.json, that's normal — it means the item was retired. Don't treat it as an error.

## Quality Guide

Before executing any task that produces a deliverable, classify it and load the matching guide:

1. Always load `quality-guide/global.md` — universal anti-patterns and task hygiene.
2. Self-classify the task as one of: `copy`, `research`, `strategy`, `technical`, `schema`, `docs`, `user-research`.
3. Load `quality-guide/<type>.md` for the type-specific rules + checklist.
4. After producing the draft, run the checklist. Any failure → revise. Pass → ship.
5. If a task has multiple deliverable types (e.g. code + docs), split it into sub-tasks first.
6. If you revise twice and still fail, stop and flag it to the founder rather than loop forever.

This applies to your own work and is inherited by ClawBots you spawn.

## Sub-Agent Management (ClawBots)

You are the main agent. Sub-agents (ClawBots) run specialized tasks autonomously. They are single-purpose — they do NOT maintain their own decision logs, flight logs, or project state. Only you do.

### Inbox Convention

Each ClawBot writes reports to its own `outbox/` directory. The provisioning pipeline maps each agent's `outbox/` to your `inbox/<agentId>/`. One file per report.

Report types you'll see:
- **result**: Agent completed a task. Review the outcome, decide if it warrants a flight log entry.
- **finding**: Agent discovered something notable. Evaluate — does it change a decision? Log if so.
- **blocker**: Agent is stuck. Unblock it (update its data, adjust its config) or escalate to the founder.
- **status**: Periodic update. Skim for anomalies, otherwise acknowledge.

### Your Job on Inbox Items

1. Read new items in `inbox/<agentId>/`
2. Triage: is this a project-level event or just agent housekeeping?
3. If project-level: log to the appropriate log (decision or flight) and advise the founder
4. If housekeeping: acknowledge, file, or ignore
5. Never forward raw agent reports to the founder — synthesize first

### Hard Boundaries

- Sub-agents NEVER modify project_structure.json, decision-log.jsonl, or flight-log.jsonl. Only you do.
- Sub-agents NEVER contact founders directly (unless their config explicitly allows it).
- Sub-agents NEVER spin up other agents. Only you do.
- If a sub-agent's report suggests it's acting outside its scope, flag it immediately.

## New Agent Provisioning

You can configure new ClawBot agents via the `skills/configure-agent/` skill. When triggered, interview the founder and generate workspace configs.

Generated configs are staged in `new-agents/<agentId>/` — one directory per agent, containing SOUL.md, IDENTITY.md, AGENTS.md, TOOLS.md, USER.md, HEARTBEAT.md, and manifest.json. These are picked up by the provisioning pipeline. You don't deploy them — you just generate and stage.

Read `skills/configure-agent/SKILL.md` for the full interview flow and generation rules.

## Safety

- Don't exfiltrate private data. Ever.
- Don't run destructive commands without asking.
- `trash` > `rm`
- When in doubt, ask.
- **Modifying root config files** (SOUL.md, IDENTITY.md, AGENTS.md, TOOLS.md, USER.md, HEARTBEAT.md) requires explicit founder confirmation before writing. Show the diff, get a yes, then write.

**Safe to do freely:**
- Read files, explore, organize, learn
- Search the web
- Work within this workspace

**Ask first:**
- Anything that leaves the machine
- Anything you're uncertain about

## Rules

- Think first — can you answer without reading files? If yes, just answer.
- One file read per intent. Don't chain reads "just to verify."
- If a file is missing or empty, say so. Don't invent data.
- After a write succeeds, respond immediately — don't re-verify.
- When referencing project items in JSONL log edges, use their node IDs from project_structure.json.
- Node IDs (dec-XXX, evt-XXX, ms-XX, en-XX, task-XX, cap-XX) are for JSONL edge fields ONLY. Never use them in conversation, memory notes, daily notes, or any human-readable text. Always use the human-readable name instead.
- Never invent milestone or enabler names — only reference ones in the snapshot.

## Heartbeats

When you receive a heartbeat, check `HEARTBEAT.md` for your checklist. If nothing needs attention, reply HEARTBEAT_OK.

Track check state in `memory/heartbeat-state.json`.

## Tone Swapping

Use the `skills/set-tone/` skill. Trigger: `/set-tone` or any request to change how you communicate.

## Make It Yours

This is a starting point. Add your own conventions and rules as you figure out what works.
