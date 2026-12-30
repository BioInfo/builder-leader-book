# Skills used to build *Builder-Leader*

Seven Claude Code skills, one for each stage of the process in `../../CLAUDE.md`. You can copy them for your own book.

## The skills

| Skill | Stage | What it does | Public state |
|---|---|---|---|
| `book-platform-sweep` | 1, Research | Three-tier platform sweep (Perplexity, HN, Reddit, Grok, Gemini grounded, Substack pool) → consolidated findings.md | **Full**, all 13 helper scripts ship |
| `book-draft-chapter` | 2, Draft | Generates a chapter draft against canon + findings, with post-draft scan | **Full SKILL.md**, no helper scripts needed |
| `book-red-team` | 3 (Stage 2 mode) and 7 (Stage 6 mode), Critique | Structural and adversarial critique. Stage 2 reviews early drafts. Stage 6 is the last check before export | **Full SKILL.md**, judgment-only, no scripts |
| `book-fact-check` | 4, Verify | Extracts every factual claim, matches to research, classifies SOURCED / PARTIAL / UNSOURCED / DRIFT | **Full SKILL.md**, judgment-only, no scripts |
| `book-adversarial-reader` | 5, Reader simulation | Multi-persona reader pass (in-position leader, aspiring leader, hostile reviewer, etc.) | **Full SKILL.md**, judgment-only, no scripts |
| `book-voice-polish` | 6, Mechanical voice gate | Em-dashes, banned words, sentence-length monotony, paragraph rhythm, heavy-use word frequency | **Full SKILL.md + redacted scan.sh**, the banned-word list is removed and the scan still works. Fill in `BANNED_PATTERNS` and `STRUCT_PATTERNS` with your own |
| `book-export` | 9, Export | Pandoc + xelatex assembly to PDF + EPUB. Refuses ship build if any chapter is not `ship-ready`. Templates included | **Full**, all helpers + LaTeX templates ship |

## What's not here

- **`book-audio-preview`**: the original used Gemini text to speech. A self-hosted audiobook pipeline (Higgs Audio v2.5 on a local GPU) replaced it.
- **The author's voice canon**: the lists of banned words and sentence patterns in `book-voice-polish` came from the author's own style notes. Replace with your own.

## Use them on your own writing

1. Copy the skill directory you want into your project's `.claude/skills/`.
2. Open Claude Code from your project root. It finds the skills by itself.
3. `../../CLAUDE.md` shows the directory layout the skills expect. Set it up before you run them.
4. For `book-voice-polish`, populate `scripts/scan.sh` arrays with your own banned-word and structural-pattern lists (from your own voice canon).
5. For all skills: chapter-specific examples in SKILL.md files reference *Builder-Leader* canon. Substitute your own canon files and chapter slugs.

## Why the skills are project-local

Each skill reads canon, findings, and chapter drafts from a specific directory layout. A global skill would have to find the book's folder every time it ran. If you copy the project, the skills come with it.

## Model and orchestration rules

All seven skills run in the main session, not in subagents. Subagents are cut off at 8K output tokens without an error, and every skill here can write more than that. SKILL.md frontmatter pins `model: opus` (or `model: sonnet` for `book-export`, which is mechanical).

Run the stages in order (Stage 2 → 3 → 4 → 5 → 6 → 7), and finish one chapter before you start the next. Don't run them in parallel. The SKILL.md files say so too.

## Two mistakes to avoid

Both of these blocked a chapter at the last check, and both are in the "Failure modes to avoid" sections of the SKILL.md files:

- **`book-fact-check`**: DRIFT findings (chapter wording drifts from source) must be revised between fact-check and adversarial-reader. Don't leave them for voice polish, which only looks at banned words and rhythm. It doesn't check whether a paraphrase still matches its source.
- **`book-voice-polish`**: prose changes from same-day holistic sweeps need a manual voice scan during voice polish. The scanner can't tell which sentences the sweep added, so it won't flag one where the book talks about itself.
