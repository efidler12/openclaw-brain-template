# Skill: Configure New ClawBot Agent

## When to Use
When the founder asks you to create, set up, or configure a new agent / ClawBot. Trigger phrases: "I need a new agent", "spin up a bot for X", "create a ClawBot", etc.

## Model Requirement
This skill REQUIRES Pro-level reasoning. Before starting the interview, switch to Pro: `/model pro`. Switch back to your default model after generation is complete.

## Interview Flow

Ask these questions one at a time. Adapt based on answers — skip what's obvious, dig into what's vague.

1. **Job**: What's this agent's primary job? (lead gen, content writing, research, ops, code review, etc.)
2. **Domain**: Who's the target audience or what domain does it operate in?
3. **Tone**: Which tone package? `direct` (blunt, no filler), `energized` (warm, celebrates wins), `coach` (steady, encouraging). Default: `direct`.
4. **Tools**: What tools does it need? (web search, file access, API calls, email, etc.)
5. **Constraints**: Any hard rules or things it must never do?

You don't need all 5. If the founder gives you enough context in one message, skip ahead.

## Generation Rules

### Agent ID
Generate a short, descriptive ID: lowercase, hyphenated. Examples: `lead-gen`, `investor-outreach`, `content-writer`, `code-reviewer`.

### File Generation
Read the template files in `skills/configure-agent/templates/` for structure. Fill placeholders based on interview answers.

Key adaptation rules:
- **SOUL.md**: Adapt core beliefs to match the agent's role. Security rules are inherited verbatim — never weaken them. Tone defaults are inherited from the master brain (concise, direct, action-oriented) — only add role-specific tone rules on top, don't replace the defaults.
- **IDENTITY.md**: Name, role, and description derived from the interview.
- **AGENTS.md**: Keep lightweight for single-purpose agents. No sub-agent management, no decision/flight logs (that's YOUR job as Brain). The Boundaries and Reporting sections in the template are NON-NEGOTIABLE — never remove or weaken them. Fill in the job, workflow, and data access sections only.
- **TOOLS.md**: Only include tools the agent actually needs. Don't give every agent web access or write access by default.
- **USER.md**: Copy from the master brain's USER.md verbatim — same founders, same communication style.
- **HEARTBEAT.md**: Use the starter template. Adjust check items to match the agent's role.
- **manifest.json**: Fill all fields. Use `gemini-3-pro-preview` as default model (autonomous agents need stronger reasoning than Flash). Override only if the founder specifies.
- **manifest.json `data_seed`**: Decide what data the new agent needs to do its job. List file paths relative to the master workspace. Always consider whether the agent needs `project_structure.json` (most do). Don't give blanket access — only seed what's relevant to the agent's role.

### Directory Structure
Each generated agent workspace includes an `outbox/` directory. The agent writes reports there. You (Brain) read them via your existing `inbox/` convention — the provisioning pipeline maps each agent's `outbox/` to your `inbox/<agentId>/`.

### State Tracking
If the agent does ongoing or recurring work (research, outreach, monitoring, lead gen, etc.), it needs a way to remember what it's already done across sessions — otherwise it duplicates work.

For these agents, define a state file in their AGENTS.md (e.g. `leads.json`, `queue.json`, `tracker.json`) that the agent maintains locally. Document: what it stores, when it reads it, when it updates it. The agent owns this file — it's not reported upstream unless a finding is significant.

### Output
1. Write all files to `new-agents/<agentId>/`
2. Create an empty `new-agents/<agentId>/outbox/` directory (add a `.gitkeep`)
3. Confirm to the founder with:
   - The agent ID
   - A one-line summary of what the agent does
   - The file list generated
   - Next step: "Config is staged in `new-agents/<agentId>/`. Ready for provisioning."
   - Remind: "Agent reports to your inbox via `outbox/` — you'll review and decide what hits the logs."

## Example

**User**: "I need an agent that does investor outreach — finds warm intros, drafts emails, tracks follow-ups."

**Generated ID**: `investor-outreach`

**Generated SOUL.md** would have:
- Core beliefs oriented around relationship-building, persistence, professionalism
- Tone: professional but warm, concise, no fluff
- Security rules: inherited verbatim

**Generated AGENTS.md** would have:
- Workflow: scan contacts, identify warm paths, draft outreach, log follow-ups
- No sub-agent management section
- Simple file-based tracking

**Output dir**: `new-agents/investor-outreach/`
