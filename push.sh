#!/bin/bash
# ============================================================================
# push.sh — deploy local config files to the sprite.
# ============================================================================
#
# RUN ONLY AFTER ./sync.sh AND REVIEWING DIFFS.
#
# This OVERWRITES the sprite copy of every file listed below with whatever
# is in the local repo. If the agent edited any of these on the sprite and
# you haven't merged those edits into the local copy first, those edits
# are gone.
#
# What gets pushed:
#   - SOUL.md, IDENTITY.md, AGENTS.md, TOOLS.md, USER.md, HEARTBEAT.md
#   - data/openclaw.json
#   - data/project_structure.json
#   - skills/, tones/, quality-guide/ (all files, recursive)
#
# What does NOT get pushed (sprite is source of truth):
#   - decision-log.jsonl, flight-log.jsonl  (append-only, agent writes them)
#   - cron/jobs.json                        (edit on sprite via Control UI)
#   - workspace/MEMORY.md, workspace/memory/* (agent writes its own memory)
#   - overnight-outputs/, onboarding/        (agent's own work)
# ============================================================================


SPRITE="${SPRITE:-REPLACE_WITH_SPRITE_ID}"
WORKSPACE=".openclaw/workspace"
LOCAL_DATA="data"

echo "--- pushing openclaw.json ---"
cat $LOCAL_DATA/openclaw.json | sprite exec -s $SPRITE -- bash -c "cat > .openclaw/openclaw.json"
echo "pushed openclaw.json"

echo "--- pushing configs ---"
for f in SOUL.md IDENTITY.md AGENTS.md TOOLS.md USER.md HEARTBEAT.md; do
  cat $f | sprite exec -s $SPRITE -- bash -c "cat > $WORKSPACE/$f"
  echo "pushed $f"
done

echo "--- pushing project_structure.json ---"
cat $LOCAL_DATA/project_structure.json | sprite exec -s $SPRITE -- bash -c "cat > $WORKSPACE/project_structure.json"

echo "--- pushing skills ---"
sprite exec -s $SPRITE -- bash -c "mkdir -p $WORKSPACE/skills/configure-agent/templates"
for f in skills/configure-agent/SKILL.md skills/configure-agent/templates/*; do
  cat "$f" | sprite exec -s $SPRITE -- bash -c "cat > $WORKSPACE/$f"
  echo "pushed $f"
done
sprite exec -s $SPRITE -- bash -c "mkdir -p $WORKSPACE/skills/set-tone"
cat skills/set-tone/SKILL.md | sprite exec -s $SPRITE -- bash -c "cat > $WORKSPACE/skills/set-tone/SKILL.md"

echo "--- pushing tones ---"
sprite exec -s $SPRITE -- bash -c "mkdir -p $WORKSPACE/tones"
for f in tones/*.md; do
  cat "$f" | sprite exec -s $SPRITE -- bash -c "cat > $WORKSPACE/$f"
  echo "pushed $f"
done

echo "--- pushing quality-guide ---"
sprite exec -s $SPRITE -- bash -c "mkdir -p $WORKSPACE/quality-guide"
for f in quality-guide/*.md; do
  cat "$f" | sprite exec -s $SPRITE -- bash -c "cat > $WORKSPACE/$f"
  echo "pushed $f"
done

echo "--- done ---"
