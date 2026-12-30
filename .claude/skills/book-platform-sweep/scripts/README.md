# `book-platform-sweep/scripts/`

These scripts are **thin wrappers** around a separate skill called `topic-platform-sweep`, which is not in this repo. Each one turns a chapter slug into a research directory and passes the rest along.

## What's in here

Each `*-sweep.sh` script (Perplexity, HN, Reddit, Grok, Gemini, Substack, etc.) is roughly:

```bash
#!/usr/bin/env bash
SLUG="$1"; shift
exec "${TOPIC_SWEEP_ROOT:?set it to your topic-platform-sweep scripts directory}/<platform>-sweep.sh" \
  "${BOOK_ROOT:-$PWD}/research/${SLUG}" "$SLUG" "$@"
```

They read two environment variables:

- `BOOK_ROOT`: the root of your book project. Defaults to `$PWD` (run from book root).
- `TOPIC_SWEEP_ROOT`: the path to your `topic-platform-sweep` skill scripts directory. No default; must be set.

The `synth-chapter.sh`, `fetch-discovery-urls.sh`, and `url-summarize.sh` scripts follow the same pattern. `gemini-discovery-only.sh` is the exception: it calls the Gemini API itself and needs `GEMINI_API_KEY`.

## What's NOT in here

The `topic-platform-sweep` skill has the code that calls each search source (Perplexity API, Hacker News Algolia, Reddit JSON, Grok x_search, Gemini grounded search, Substack scraping, Firecrawl URL bodies). The author uses it for all kinds of research.

## Use the wrappers yourself

1. **Write your own sweep scripts** (recommended). Each platform has a public API or scrape pattern. Implement one `<platform>-sweep.sh` per platform that takes `(output_dir, slug, ...args)` and writes a Tier-1 raw research file. Set `TOPIC_SWEEP_ROOT` to wherever you put them.

2. **Skip the sweep wrappers entirely.** The `book-platform-sweep` SKILL.md describes the three-tier research pattern. You can run the searches by hand and save the results to the same files. It's slower and needs no setup.

## What SKILL.md covers

The SKILL.md at the parent directory describes the full three-tier sweep, the file naming contract, the consolidation pass, and the floor (six raw files per chapter minimum). It assumes the sweep scripts exist. If you're doing it by hand, follow its steps yourself.
