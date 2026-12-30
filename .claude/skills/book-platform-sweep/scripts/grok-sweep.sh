#!/usr/bin/env bash
# Book wrapper. Usage: grok-sweep.sh <chapter-slug> <query>
SLUG="$1"; shift
exec "${TOPIC_SWEEP_ROOT:?set it to your topic-platform-sweep scripts directory}/grok-sweep.sh" \
  "${BOOK_ROOT:-$PWD}/research/${SLUG}" "$SLUG" "$@"
