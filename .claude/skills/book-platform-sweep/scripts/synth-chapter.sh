#!/usr/bin/env bash
# Book wrapper around synth-quick.sh (Tier-3 spot-check; real Tier 3 = Opus subagent).
# Usage: synth-chapter.sh <chapter-slug>
SLUG="$1"
exec "${TOPIC_SWEEP_ROOT:?set it to your topic-platform-sweep scripts directory}/synth-quick.sh" \
  "${BOOK_ROOT:-$PWD}/research/${SLUG}" "$SLUG"
