#!/bin/bash
# ============================================================================
# sync.sh — pull everything from the sprite, never push.
# ============================================================================
#
# WHAT THIS DOES
#   Pulls the sprite's full state into this repo for review. Nothing is
#   pushed back. Configs (the .md files Alice reads) go into data/staging/
#   so you can diff them against the live local copies before deciding what
#   to keep. Everything else (logs, memory, overnight outputs, cron history)
#   goes straight into data/.
#
# WHY THE SPLIT
#   Two editors touch the same files: you (via Claude Code, locally) and
#   the agent (live on the sprite). A blind two-way sync clobbers whichever
#   side wasn't edited last. So:
#     - logs, memory, outputs    -> sprite is source of truth, pull only
#     - SOUL/AGENTS/USER/etc     -> ambiguous, stage + diff for manual merge
#     - cron jobs.json           -> sprite is source of truth, diff vs git
#
# WORKFLOW
#   1. ./sync.sh                    pulls sprite -> local + staging
#   2. read the DIFFS section       see what diverged
#   3. ask Claude to walk diffs     decide which side wins per file
#   4. edit the local copies        keep what you want
#   5. ./push.sh                    deploy local configs to sprite
#   6. git commit + PR              snapshot to GitHub
#
# WHAT GETS GITIGNORED (see .gitignore)
#   data/openclaw.json              contains the gateway auth token
#   data/staging/                   throwaway compare buffer
#   data/devices/                   device pairing identity
#   data/quality-test-outputs/      our scratch test runs, not project work
#   data/logs/config-audit.jsonl    chatty audit log
#
# WHAT'S NOT PULLED AT ALL
#   .openclaw/memory/main.sqlite    auto-rebuilt index of memory/*.md (derived)
#   .openclaw/tasks/*.sqlite        runtime task state (derived)
#   .openclaw/flows/*.sqlite        runtime flow state (derived)
#   .openclaw/.env                  secrets
#   .openclaw/identity/             auth tokens
#   .openclaw/extensions/           installed plugins (like node_modules)
#   *.bak / update-check.json       junk
#
# ALL DIRECTORY LISTINGS ARE DYNAMIC — new files appear automatically.
# ============================================================================

SPRITE="${SPRITE:-REPLACE_WITH_SPRITE_ID}"
WORKSPACE=".openclaw/workspace"
LOCAL_DATA="data"
STAGING="data/staging"

# Pull a full directory tree (relative paths, recursive). Args: <sprite_dir> <local_dir>
pull_tree() {
  local src="$1" dst="$2"
  for f in $(sprite exec -s $SPRITE -- find "$src" -type f 2>/dev/null | sed "s|$src/||"); do
    mkdir -p "$dst/$(dirname "$f")"
    sprite exec -s $SPRITE -- cat "$src/$f" > "$dst/$f" && echo "  $f"
  done
}

mkdir -p $STAGING $LOCAL_DATA/memory $LOCAL_DATA/overnight-outputs $LOCAL_DATA/onboarding $LOCAL_DATA/cron/runs $LOCAL_DATA/logs $LOCAL_DATA/devices

echo "=== LOGS ==="
sprite exec -s $SPRITE -- cat $WORKSPACE/decision-log.jsonl > $LOCAL_DATA/decision-log.jsonl
sprite exec -s $SPRITE -- cat $WORKSPACE/flight-log.jsonl > $LOCAL_DATA/flight-log.jsonl
echo "decision-log.jsonl: $(wc -l < $LOCAL_DATA/decision-log.jsonl) lines"
echo "flight-log.jsonl:   $(wc -l < $LOCAL_DATA/flight-log.jsonl) lines"

echo ""
echo "=== OPENCLAW CONFIG ==="
sprite exec -s $SPRITE -- cat .openclaw/openclaw.json > $LOCAL_DATA/openclaw.json
sprite exec -s $SPRITE -- cat .openclaw/cron/jobs.json > $LOCAL_DATA/cron/jobs.json
echo "pulled openclaw.json, cron/jobs.json"

echo ""
echo "=== CRON RUN LOGS ==="
pull_tree .openclaw/cron/runs $LOCAL_DATA/cron/runs

echo ""
echo "=== AGENT MEMORY ==="
sprite exec -s $SPRITE -- cat $WORKSPACE/MEMORY.md > $LOCAL_DATA/memory/MEMORY.md && echo "  MEMORY.md"
pull_tree $WORKSPACE/memory $LOCAL_DATA/memory

echo ""
echo "=== CONFIGS (into staging) ==="
for f in $(sprite exec -s $SPRITE -- find $WORKSPACE -maxdepth 1 -name "*.md" -type f 2>/dev/null | sed "s|$WORKSPACE/||"); do
  sprite exec -s $SPRITE -- cat $WORKSPACE/$f > $STAGING/$f
  echo "  $f"
done

echo ""
echo "=== PROJECT STRUCTURE (into staging) ==="
sprite exec -s $SPRITE -- cat $WORKSPACE/project_structure.json > $STAGING/project_structure.json
echo "  project_structure.json"

echo ""
echo "=== SKILLS (into staging) ==="
pull_tree $WORKSPACE/skills $STAGING/skills

echo ""
echo "=== TONES (into staging) ==="
pull_tree $WORKSPACE/tones $STAGING/tones

echo ""
echo "=== QUALITY GUIDE (into staging) ==="
pull_tree $WORKSPACE/quality-guide $STAGING/quality-guide

echo ""
echo "=== OVERNIGHT OUTPUTS ==="
pull_tree $WORKSPACE/overnight-outputs $LOCAL_DATA/overnight-outputs

echo ""
echo "=== ONBOARDING ==="
pull_tree $WORKSPACE/onboarding $LOCAL_DATA/onboarding

echo ""
echo "=== QUALITY TEST OUTPUTS (gitignored) ==="
mkdir -p $LOCAL_DATA/quality-test-outputs
pull_tree $WORKSPACE/quality-test-outputs $LOCAL_DATA/quality-test-outputs

echo ""
echo "=== SYSTEM LOGS ==="
pull_tree .openclaw/logs $LOCAL_DATA/logs

echo ""
echo "=== DEVICES ==="
pull_tree .openclaw/devices $LOCAL_DATA/devices

echo ""
echo "=== DIFFS (local vs sprite) ==="
for f in SOUL.md IDENTITY.md AGENTS.md TOOLS.md USER.md HEARTBEAT.md; do
  if [ -f "$STAGING/$f" ]; then
    if ! diff -q $f $STAGING/$f > /dev/null 2>&1; then
      echo "CHANGED: $f"
    else
      echo "same:    $f"
    fi
  fi
done

if ! diff -q $LOCAL_DATA/project_structure.json $STAGING/project_structure.json > /dev/null 2>&1; then
  echo "CHANGED: project_structure.json"
else
  echo "same:    project_structure.json"
fi

if git show HEAD:$LOCAL_DATA/cron/jobs.json > /tmp/jobs_committed.json 2>/dev/null; then
  if ! diff -q /tmp/jobs_committed.json $LOCAL_DATA/cron/jobs.json > /dev/null 2>&1; then
    echo "CHANGED: cron/jobs.json (vs last commit)"
  else
    echo "same:    cron/jobs.json"
  fi
else
  echo "NEW:     cron/jobs.json (not yet committed)"
fi

# Recursive diff for directory trees that live BOTH in repo root AND in staging.
# Reports any file that differs, exists only locally, or exists only on sprite.
for d in skills tones quality-guide; do
  if [ -d "$d" ] && [ -d "$STAGING/$d" ]; then
    diff_out=$(diff -rq "$d" "$STAGING/$d" 2>&1)
    if [ -z "$diff_out" ]; then
      echo "same:    $d/"
    else
      echo "CHANGED: $d/"
      echo "$diff_out" | sed 's/^/         /'
    fi
  fi
done

echo ""
echo "=== done. review data/staging/ vs local, then run push.sh to deploy. ==="
