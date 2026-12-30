# Production stats

The numbers behind *Builder-Leader: The AI Exoskeleton That Crosses the Gap*.

The book is 33,673 words: a preface, nine chapters and an epilogue. It comes as a 120-page PDF and an EPUB.

## Manuscript

| Metric | Count |
|---|---|
| Manuscript artifacts (preface + 9 chapters + epilogue) | 11 |
| Total words | 33,673 |
| Final PDF | 120 pages |
| EPUB | 76 KB, single-file body |
| Status field on every artifact at ship | `ship-ready` |

| Chapter | Words |
|---|---:|
| Preface | 1,784 |
| 1. Two Groups Speaking Past Each Other | 3,887 |
| 2. What You See From the Other Side | 4,138 |
| 3. Why Your Org Can't Cross Institutionally | 2,764 |
| 4. The Harness and What's In It | 3,396 |
| 5. The Builder Inside | 3,368 |
| 6. Start With Claude Code | 3,513 |
| 7. Building Your Personal Harness | 3,103 |
| 8. From One Operator to a Team | 2,785 |
| 9. Leading From the Other Side | 3,472 |
| Epilogue | 1,463 |

## Research

| Metric | Count |
|---|---:|
| Per-chapter research findings files | 11 |
| Raw research files (Tier-1 platform sweeps + Tier-2 discovery) | 117 |
| Total lines of raw research material | 28,282 |
| Unique citation keys in master source-index | 30+ |
| Claims tracked in claims-to-verify queue | 363 lines |
| Claims promoted to verified-claims | 108 lines |

`book-platform-sweep` requires at least six raw research files per chapter, sourced across Perplexity, Hacker News (with comment bodies), Reddit (with post bodies), Grok x_search, Gemini grounded search, and a shared Substack pool. On top of that there is a discovery sweep ("surprise me") and a pass that pulls the text of each URL.

## Review stages

The book went through nine stages in order.

| Stage | Pass type | Per-chapter artifact | Manuscript-wide summary |
|---|---|---|---|
| 1 | Research | `research/<ch>/findings.md` | — |
| 2 | Draft | `chapters/NN-<slug>.md` | — |
| 3 | Stage 2 red team (structural + adversarial) | `04_red_team.md` | `STAGE_2_SUMMARY.md` |
| 4 | Fact-check (assertion registry) | `01_assertion_registry.md` | — |
| 5 | Adversarial reader (multi-persona) | `05_adversarial_reader.md` | `STAGE_4_SUMMARY.md` |
| 6 | Voice polish (mechanical + judgment) | `06_voice_polish.md` | `STAGE_5_SUMMARY.md` |
| 7 | Stage 6 red team (final rigor gate) | `07_red_team_v2.md` | `STAGE_6_SUMMARY.md` |
| 8 | Close-out (apply blockers, resolve questions, advance status) | inline | — |
| 9 | Ship-time citation verify | inline + Wayback | — |

| Metric | Count |
|---|---:|
| Per-chapter rigor artifacts | 55 (5 stages × 11 chapters) |
| Manuscript-wide stage summaries | 4 |
| Total factual claims extracted across all chapters | 169 |
| Stage 6 (final gate) blockers caught after six prior passes | 2 |
| Stage 6 questions the author had to answer | 27 |

## Reading these numbers

They describe one book by one author. They don't tell you how long a nonfiction book takes, or how long this one would have taken with a different setup or a team of people.

The harness sped up the typing. The author still read everything and decided what stayed.
