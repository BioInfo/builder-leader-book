#!/usr/bin/env bash
# Book wrapper. Usage: fetch-discovery-urls.sh <chapter-slug>
SLUG="$1"
exec "${TOPIC_SWEEP_ROOT:?set it to your topic-platform-sweep scripts directory}/fetch-discovery-urls.sh" \
  "${BOOK_ROOT:-$PWD}/research/${SLUG}" "$SLUG"
