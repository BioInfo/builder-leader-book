#!/usr/bin/env bash
# Book wrapper. Usage: url-summarize.sh <chapter-slug>
SLUG="$1"
exec "${TOPIC_SWEEP_ROOT:?set it to your topic-platform-sweep scripts directory}/url-summarize.sh" \
  "${BOOK_ROOT:-$PWD}/research/${SLUG}" "$SLUG"
