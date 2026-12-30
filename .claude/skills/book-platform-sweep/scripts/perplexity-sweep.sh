#!/usr/bin/env bash
# Book wrapper around topic-platform-sweep/scripts/perplexity-sweep.sh
# Usage: perplexity-sweep.sh <chapter-slug> <query>
SLUG="$1"; shift
exec "${TOPIC_SWEEP_ROOT:?set it to your topic-platform-sweep scripts directory}/perplexity-sweep.sh" \
  "${BOOK_ROOT:-$PWD}/research/${SLUG}" "$SLUG" "$@"
