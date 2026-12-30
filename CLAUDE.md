# CLAUDE.md: Builder-Leader (public samples)

How the project behind *Builder-Leader: The AI Exoskeleton That Crosses the Gap* is set up. Read it if you're using the skills in `.claude/skills/` on your own book and need to know what they expect, or if you want to see how the book was made.

The author's private repo has the full version of this file, with personal paths and names in it.

---

## What this is

A nonfiction book on what knowledge work looks like when a senior leader operates through a persistent, multi-agent harness instead of a chat session.

The book was written with the setup it describes. The skills are under `.claude/skills/`, and the `_samples/` directories show what they produce.

## Production pipeline

Every chapter went through nine stages before it was marked `ship-ready`:

| Stage | What runs | Skill | Artifact |
|---|---|---|---|
| 1 | Three-tier research sweep | `book-platform-sweep` | `research/<chapter>/findings.md` + raw files |
| 2 | First draft against canon + research | `book-draft-chapter` | `chapters/NN-<slug>.md` |
| 3 | Structural and adversarial critique | `book-red-team` (Stage 2 mode) | `review-work/<chapter>/04_red_team.md` |
| 4 | Fact-check assertion registry | `book-fact-check` | `review-work/<chapter>/01_assertion_registry.md` |
| 5 | Multi-persona reader simulation | `book-adversarial-reader` | `review-work/<chapter>/05_adversarial_reader.md` |
| 6 | Mechanical voice polish | `book-voice-polish` | `review-work/<chapter>/06_voice_polish.md` |
| 7 | Second red team (final rigor gate) | `book-red-team` (Stage 6 mode) | `review-work/<chapter>/07_red_team_v2.md` |
| 8 | Close-out (apply blockers, resolve questions) | inline judgment | chapter status advances to `ship-ready` |
| 9 | Ship-time citation verify | manual + Wayback | source-index updates |

After all 11 manuscript artifacts pass Stage 7, `book-export` assembles the PDF and EPUB.

## Directory layout

The skills expect this directory layout. Copy it and they work without changes.

```
research/
  source-index.md          ← master citation source list
  claims-to-verify.md      ← rolling queue; drafts append, fact-check drains
  verified-claims.md       ← consolidated after claims verify
  NN-<chapter-slug>/
    findings.md            ← consolidated, chapter-level. Drafting reads this first.
    _raw/
      README.md            ← required. Inventory of files.
      <slug>-YYYY-MM-DD.md
chapters/
  NN-<chapter-slug>.md     ← frontmatter: chapter, title, slug, status, word_count, sources, last_drafted
review-work/
  NN-<chapter-slug>/
    01_assertion_registry.md
    04_red_team.md
    05_adversarial_reader.md
    06_voice_polish.md
    07_red_team_v2.md
canon/
  thesis.md                ← single-paragraph pitch + one-sentence thesis + three-bullet skeleton
  outline.md               ← chapter list with per-chapter synopsis
  audience.md              ← who the book is written for
  book-voice.md            ← book-specific voice extensions on top of author's global voice
  voices-to-track.md       ← six tiers of voices in the topic landscape
  book-craft-notes.md      ← craft and structural decisions
planning/
  next-session-agenda.md   ← first moves for the next session
  sessions/
    session-YYYY-MM-DD-<slug>.md
```

Filenames in `_raw/` use platform-first or topic-first slugs with a date suffix: `hn-<topic>-YYYY-MM-DD.md`, `perplexity-<topic>-YYYY-MM-DD.md`, `agi-skeptics-YYYY-MM-DD.md`.

## Hard rule: research before drafting

Finish a chapter's three-tier research sweep before you draft it. Floor: at least six raw research files per chapter. The `book-platform-sweep` skill enforces this floor and creates the directory structure on first run.

## Voice canon

Every skill that touches prose reads the author's voice canon at session start:

- A global voice file (banned words/phrases, register ladder, structural anti-patterns, authenticity rules).
- A book-specific voice file (`canon/book-voice.md`) that adds rules for this book (e.g., the rotation whitelist for "harness" as a synonym for "exoskeleton").

The voice canon isn't in this repo. The SKILL.md files describe what they look for, and you supply your own.

## Other rules

- No em-dashes. Use commas, periods, parentheses.
- Drafted prose runs through a post-draft scan for banned words, em-dashes, and structural anti-patterns.
- Bash scripts use `#!/usr/bin/env bash` (not `/bin/bash`, which is 3.2 on macOS and missing `mapfile`/associative arrays).
- Python uses `uv` for venvs, not `pip --break-system-packages`.

## When a session opens

1. Read this file.
2. Read `README.md` for what's in the repo.
3. Read `PRODUCTION-STATS.md` for the numbers.
4. If you're working with the skills on your own writing, look at the `_samples/` directories to see what the artifacts look like in production.

## Skill model rules

Most of the skills have to make calls about voice and argument. Each skill's frontmatter pins `model: opus` (or `model: sonnet` for the export skill, which is mechanical). Subagent forks were not used for any drafting / red-team / fact-check / voice-polish work because subagents are cut off at 8K output tokens without an error. All judgment work runs inline on main-context Opus.

## Using it for another book

1. Create the directory layout above in a new project.
2. Copy `.claude/skills/book-*` into the new project's `.claude/skills/`.
3. Write your own canon files (the SKILL.md files describe what each canon file is for).
4. Run `book-platform-sweep` for chapter 1 to start the research.
5. Run `book-draft-chapter` to produce the first draft.
6. Run the other review stages on each chapter.
7. Run `book-export` when all chapters reach `ship-ready`.

The skills work for a book on any subject if you keep the directory layout.
