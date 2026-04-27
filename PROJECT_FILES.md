# PROJECT_FILES.md

What the provisioning system fills in to turn this template into a working brain.

## Placeholder Variables

All placeholders use `{{VARIABLE_NAME}}` syntax. Replace them at provisioning time.

### Agent Identity (`IDENTITY.md`)
| Variable | Example | Notes |
|---|---|---|
| `{{AGENT_NAME}}` | `Brain` | Agent's chosen name |
| `{{AGENT_CREATURE}}` | `AI co-founder` | What kind of being |
| `{{AGENT_ROLE}}` | `Project Master for {{PROJECT_NAME}}` | One-line role |
| `{{AGENT_VIBE}}` | `Sharp, proactive, concise` | Personality vibe |
| `{{TONE_PACKAGE}}` | `direct` | One of `direct` / `energized` / `coach` (see `tones/`) |
| `{{AGENT_EMOJI}}` | `🧠` | Signature emoji |
| `{{AGENT_DESCRIPTION}}` | `The persistent intelligence behind {{PROJECT_NAME}}...` | Longer self-description |
| `{{RESIDENT_NAME}}` | `ed-f` | Founder's bldg-server resident handle |
| `{{RESIDENT_FLOOR}}` | `g/ed-f` | bldg-server floor scope |

### User (`USER.md`)
| Variable | Example | Notes |
|---|---|---|
| `{{USER_WHO}}` | `The founders of {{PROJECT_NAME}}` | Who the agent is helping |
| `{{USER_TEAM_SIZE}}` | `2 people` | Team size |
| `{{USER_COMMUNICATION_STYLE}}` | `Extremely concise. Lead with the answer.` | Tone preferences |
| `{{USER_NEEDS}}` | `A co-founder who tracks everything...` | What they need from the agent |

### Project (`SOUL.md`)
| Variable | Example | Notes |
|---|---|---|
| `{{PROJECT_NAME}}` | `Alice.In` | The project's name (used in multiple places) |
| `{{PROJECT_DESCRIPTION}}` | `A visual Project Execution Engine...` | What the project is |
| `{{PROJECT_PHASE}}` | `Pre-launch. Migrating from custom Node.js brain to OpenClaw.` | Current phase / status note |

### OpenClaw Config (`data/openclaw.example.json` → `data/openclaw.json`)
| Variable | Notes |
|---|---|
| `REPLACE_WITH_GATEWAY_TOKEN` | Sprite gateway auth token |

### Cron Jobs (`data/cron/jobs.json`)
| Variable | Example | Notes |
|---|---|---|
| `{{NIGHTLY_JOB_ID}}` | `1ec7a5a7-2953-4fd2-9f29-6f2c0f812f51` | UUID for the nightly job |
| `{{NIGHTLY_CRON_EXPR}}` | `0 21 * * *` | Cron expression in UTC (e.g. `0 21 * * *` = 4AM Indochina) |

## What the Agent Generates (do NOT seed manually)

These appear in the workspace after provisioning. The agent writes them:
- `MEMORY.md` (workspace root) and `memory/*.md` (agent's working memory)
- `decision-log.jsonl`, `flight-log.jsonl` (append-only logs)
- `project_structure.json` (synced from the project graph DB)
- `overnight-outputs/` (cron output)
- `onboarding/` (onboarding TaskFlow state)
- `inbox/` (sub-agent reports)

## Generic — keep as-is

These are reusable across projects:
- `skills/configure-agent/` — interview-based ClawBot generator
- `skills/set-tone/` — tone switcher
- `tones/` — direct / energized / coach
- `quality-guide/` — task-type quality checklists (copy, docs, research, etc.)
- `AGENTS.md` — log schemas, edge types, ID conventions, sub-agent rules
- `HEARTBEAT.md` — empty stub, fill in if you add periodic checks
- `COMMANDS.md` — slash command reference
- `CLAUDE.md` — context for Claude Code sessions
- `.gitignore`
