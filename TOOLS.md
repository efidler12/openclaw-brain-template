# Tools — Local Notes

## Workspace Files

| File | Access | Purpose |
|---|---|---|
| `project_structure.json` | Read only | Project structure from Unity graph DB (nodes have IDs) |
| `decision-log.jsonl` | Read + append | Graph-style decision log |
| `flight-log.jsonl` | Read + append | Graph-style event log |
| `inbox/` | Read | Sub-agent reports |
| `memory/` | Read + write | Daily notes and long-term memory |
| `MEMORY.md` | Read + write | Curated long-term memory |

## bldg-server Plugin

Visual model tools for the Unity workspace. Your resident floor is defined in IDENTITY.md (`Resident floor`).

**Always scope to your own resident floor. Never scan `g` directly — that's the entire server, all users.**

| Task | Use |
|---|---|
| Check what exists in your project | `bldg_scan {resident_floor}` |
| Check a specific area | `bldg_look {resident_floor}/l0/...` |
| Add a new building | `bldg_create` after navigating to the right floor |
| Update layout | `bldg_relocate` |

**Rules:**
- Use `bldg_look` for all normal work — it returns one floor level without recursing.
- Use `bldg_scan` only for explicit reconciliation (e.g. "audit what's out of sync"). Ask the founder before doing a full scan.
- Minimum scope always — look at the deepest floor that answers your question.
- `project_structure.json` is source of truth. Visual model is the representation. When they diverge, sync visual to match the JSON.
- After any project change (new enabler, task completed, milestone achieved), reflect it in the visual model.

## Rules

- Think first — can you answer without tools? If yes, don't call them.
- One tool call per intent. Don't chain reads "just to verify."
- If a tool fails, tell the user. Don't retry silently.
- Don't read project_structure.json every turn — read once per session or when asked about project structure.
