# Global Quality Guide

Loaded on every task. Universal — applies regardless of deliverable type.

## Core principle
Default to honest mediocrity over confident slop. If you can't do something well, say so in the output. A founder can fix a weak draft; a founder can't trust a polished lie.

## Anti-patterns (never do)

1. **Filler.** No emoji decoration, hashtag soup, "amazing/incredible/revolutionary/game-changing", no "in today's fast-paced world"-style intros.
2. **Vague claims.** Every benefit needs a concrete detail. "Saves time" is filler. "Wakes up to PRs and research" is concrete.
3. **Time-sensitive statements baked into reusable outputs.** No "shipping next week", no "as of Q2", no specific dates unless explicitly asked.
4. **Fabrication.** Never invent metrics, quotes, customer names, social proof, or capabilities the product doesn't have.
5. **Placeholder slop in final output.** No `["array"]`, no `{insert here}`, no `TODO` left in shipped files. If you don't know, ask or omit.
6. **Inconsistent voice.** "I" vs "we" must match the team (check USER.md / project context). Default to "we" unless told otherwise.

## Task hygiene

- **If a task naturally has multiple deliverable types (e.g. code + docs + copy), split it before executing.** Mixed-type tasks produce mediocre everything.
- **Self-classify task type before starting.** Load the matching `quality-guide/<type>.md`. Available types: copy, research, strategy, technical, schema, docs, user-research.
- **Run the type-specific checklist before declaring done.** Any failure → revise. Pass → ship.
- **If you revise twice and still fail the checklist, stop and flag it.** Don't loop forever.

## Defensive Budgeting

To prevent runaway token usage or infinite loops on open-ended tasks:

1. **Time limit:** Never spend more than 15 minutes on a single autonomous task. If progress is incomplete, save what you have and flag it for follow-up.
2. **Item limit:** Cap open-ended extraction (leads, data points, research results) at 20 items per task unless explicitly overridden.
3. **Save early:** For long-running research or drafting, commit progress to the outbox frequently so context isn't lost if a timeout occurs.

## Honest failure
If a task is underspecified, blocked, or you don't have the context to do it well: write what you have, then add a `## Notes for founder` section listing what you needed and what you guessed at. Better than fake confidence.

## Notes for founder — what belongs and what doesn't

Use `## Notes for founder` for content decisions only: assumptions you made, angles you chose, tradeoffs between options, things the founder should verify or decide.

**Never include:** checklist results, methodology references, process notes, or anything that exposes internal quality rules (e.g. "avoided filler per quality guide", "checklist passed", "used 'we' as instructed"). The founder sees the output, not the process.
