#!/usr/bin/env bash
# Book wrapper. Usage: discovery-sweep.sh <chapter-slug> <prompt>
SLUG="$1"; shift
exec "${TOPIC_SWEEP_ROOT:?set it to your topic-platform-sweep scripts directory}/discovery-sweep.sh" \
  "${BOOK_ROOT:-$PWD}/research/${SLUG}" "$SLUG" "$@"
