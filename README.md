<div align="center">

<img src=".readme-assets/hero-banner.webp" alt="Builder-Leader: The AI Exoskeleton That Crosses the Gap" width="100%" />

# Builder-Leader

### The AI Exoskeleton That Crosses the Gap

A book by **Justin Johnson** on what knowledge work looks like when a senior leader works through a set of AI agents that remember and keep running, instead of a chat window.

[![Get it on Amazon](https://img.shields.io/badge/Get%20it%20on%20Amazon-On%20sale%20now-f97316?style=for-the-badge)](https://www.amazon.com/dp/B0H3LQQ4J6)
[![Read the preface](https://img.shields.io/badge/Read%20the%20preface-PDF%20%2B%20markdown-fafafa?style=for-the-badge&labelColor=09090b)](export/preface-sample.pdf)

[![Site](https://img.shields.io/badge/site-builder--leader.com-09090b?style=flat-square)](https://builder-leader.com)
[![License](https://img.shields.io/badge/license-MIT%20%2B%20CC--BY--NC--ND-f97316?style=flat-square)](LICENSE)
[![Made with Claude Code](https://img.shields.io/badge/made%20with-Claude%20Code-09090b?style=flat-square)](https://claude.ai/code)
[![Words](https://img.shields.io/badge/manuscript-33%2C673%20words-09090b?style=flat-square)](PRODUCTION-STATS.md)
[![Pages](https://img.shields.io/badge/typeset-120%20pages-09090b?style=flat-square)](PRODUCTION-STATS.md)

</div>

---

This repo is for readers who want a sample of the book and for writers who want the Claude Code skills it was made with. It has the full preface, one chapter's research and review files, the skills, and a field guide with an exercise for each chapter. The other ten chapters are in the book.

**[Get it on Amazon](https://www.amazon.com/dp/B0H3LQQ4J6)**, or read more at **[builder-leader.com](https://builder-leader.com)**.

## Read the preface

- [Markdown](chapters/_sample/00-preface.md)
- [Typeset PDF](export/preface-sample.pdf)

## Try the field guide

[`field-guide/`](field-guide/) has nine exercises you do on your own files. The [first one](field-guide/01-two-groups.md) is a fifteen-minute self-audit.

## How the book was made

<div align="center">

<img src=".readme-assets/pipeline-infographic.webp" alt="Nine-stage production pipeline from canon to ship" width="100%" />

</div>

Every chapter went through nine stages, in order.

| Stage | What it does | Per-chapter artifact |
|---|---|---|
| **1. Canon** | Thesis, outline, audience, voice locked at kickoff. | `canon/` |
| **2. Research** | Three-tier platform sweep before drafting. Floor: six raw research files per chapter. | `research/<ch>/findings.md` |
| **3. Draft** | Chapter generated against canon and findings. Post-draft scan for voice violations. | `chapters/NN-<slug>.md` |
| **4. Stage 2 red team** | Structural and adversarial critique. Weak arguments, unsupported claims. | `04_red_team.md` |
| **5. Fact-check** | Every factual claim extracted, matched to a source, classified. | `01_assertion_registry.md` |
| **6. Adversarial reader** | Multi-persona reader simulation, including the hostile reviewer the book argues against. | `05_adversarial_reader.md` |
| **7. Voice polish** | Mechanical scan for banned words, em-dashes, sentence-length monotony, then Opus reviews each hit. | `06_voice_polish.md` |
| **8. Stage 6 red team** | The last check. Looks for what the six earlier passes missed. | `07_red_team_v2.md` |
| **9. Ship** | Apply blockers, resolve open questions, advance status, citation re-verify against live sources. | inline + Wayback archive |

[PRODUCTION-STATS.md](PRODUCTION-STATS.md) has the numbers: claims, citations, and words per chapter.

## What's in this repo

| Directory | What's there | What's left out |
|---|---|---|
| `chapters/_sample/` | The full preface. | The other 10 chapters. |
| `export/` | Typeset PDF of the preface. | The full PDF and EPUB. |
| `.claude/skills/` | The Claude Code skills used to build the book. | The author's banned-word lists. |
| `research/_samples/` | One chapter's research findings (Ch 7, personal harness building). | The rest of the research. |
| `review-work/_samples/` | One chapter's review files, plus the summary from ship day. | The other chapters' review files. |
| `planning/_samples/` | One session log, from ship day. | All other session logs. |
| `canon/` | A list of the planning files behind the book. | The files themselves. |
| `field-guide/` | Exercises for each chapter. | |
| `PRODUCTION-STATS.md` | One page of numbers. | |

## Use the skills

There are seven, covering research sweeps, drafting, critique, fact-checking, simulated readers, voice polish and export to PDF and EPUB. To use them on your own book:

1. Copy a skill directory into your project's `.claude/skills/` folder.
2. Open Claude Code from your project root. It finds the skills by itself.
3. Replace the banned-word lists, canon files and chapter names with your own. [CLAUDE.md](CLAUDE.md) shows the folder layout the skills expect.

The research skill calls search scripts that aren't in this repo. Its [README](.claude/skills/book-platform-sweep/scripts/README.md) says what to do about that.

## Related repos

- **[Claudelicious](https://github.com/BioInfo/claudelicious)**: how I set up Claude Code, with docs, hooks, skills and templates you can copy.
- **[Slopless](https://github.com/BioInfo/slopless)**: a linter for AI-sounding prose, plus the Claude Code rules and hooks I use.

## Author

**Justin Johnson** built and led an AI Center of Excellence at a Fortune 500 pharmaceutical company, and now leads Applied Data and AI in R&D at an AI-driven biotech. He writes [Run Data Run](https://rundatarun.io) and the [AIXplore](https://ai.rundatarun.io) technical blog.

- Site: [builder-leader.com](https://builder-leader.com)
- Substack: [Run Data Run](https://rundatarun.io)
- LinkedIn: [justinhaywardjohnson](https://www.linkedin.com/in/justinhaywardjohnson/)
- X: [@builderleader](https://x.com/builderleader)

## License

- **Code and skills:** MIT.
- **Sample artifacts and the preface:** CC-BY-NC-ND 4.0 (read, share, attribute; no commercial use, no derivatives).
- **The book itself:** All rights reserved.

See [LICENSE](LICENSE) for full terms.
