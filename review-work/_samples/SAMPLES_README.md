# Sample review-work artifacts

Review files from one chapter of the book, Chapter 7, *Building Your Personal Harness*, plus the summary from ship day. Chapter 7 was chosen because its source material is already public (see `research/_samples/SAMPLES_README.md`).

Every chapter in the book has all five per-chapter artifacts below. The full set across 11 manuscript artifacts is held in the author's private working repo.

## What's here

### Per-chapter (one chapter, Ch 7)

- `07-building-your-personal-harness/01_assertion_registry.md`: **Stage 3 fact-check.** Every factual claim in the chapter, classified SOURCED / PARTIAL / UNSOURCED / DRIFT, traced to a research entry. Produced by the `book-fact-check` skill.
- `07-building-your-personal-harness/04_red_team.md`: **Stage 2 red team.** Structural and adversarial critique. Weak arguments, unsupported claims, opposing views it doesn't answer. Produced by `book-red-team` (Stage 2 mode).
- `07-building-your-personal-harness/05_adversarial_reader.md`: **Stage 4 multi-persona reader.** The model reads the chapter as the people it's written for: an in-position senior leader, an aspiring leader, a Fortune 500 CEO reader, and a hostile reviewer who disagrees with the book's thesis. Each persona's critique is captured. Loop until critiques converge. Produced by `book-adversarial-reader`.
- `07-building-your-personal-harness/06_voice_polish.md`: **Stage 5 voice polish.** Mechanical scan (em-dashes, banned words, sentence-length monotony, paragraph rhythm, banned constructions, heavy-use content-word frequency) plus per-hit Opus judgment. Each fix logged. Produced by `book-voice-polish`.
- `07-building-your-personal-harness/07_red_team_v2.md`: **Stage 6 second red team.** The last check before export. Looks for what the six earlier passes missed. Produced by `book-red-team` (Stage 6 mode).

### Manuscript-wide

- `STAGE_6_SUMMARY.md`: the manuscript-wide summary written at ship time. Aggregates Stage 6 findings across all 11 chapters. Captures cross-chapter dependencies, blockers applied, author-judgment questions resolved, and the overall ship verdict.

## What's not here

Two artifacts that exist per chapter in the private repo but are not included in the public sample:

- `02_data_verification.md`: quantitative claim cross-check against source data. Intentionally redundant with `01_assertion_registry.md` for chapters that don't carry heavy quantitative load.
- `03_structural_proposal.md`: argument structure and narrative-flow critique. For Ch 7 specifically, this artifact wasn't produced because the chapter was structurally clean from draft 1.

## Reading them

The filenames and formats are fixed, so your own runs of `book-fact-check`, `book-red-team` and the rest will produce files like these. The numbered prefix (`01_`, `04_`, `05_`, `06_`, `07_`) matches the review stage. The `README.md` at the repo root lists all nine.

If you only want to see how a chapter changed, start with `04_red_team.md` and `05_adversarial_reader.md`.
