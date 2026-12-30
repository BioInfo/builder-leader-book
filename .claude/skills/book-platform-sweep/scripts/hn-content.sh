#!/usr/bin/env bash
# Book wrapper. Usage: hn-content.sh <chapter-slug>
SLUG="$1"
exec "${TOPIC_SWEEP_ROOT:?set it to your topic-platform-sweep scripts directory}/hn-content.sh" \
  "${BOOK_ROOT:-$PWD}/research/${SLUG}" "$SLUG"
