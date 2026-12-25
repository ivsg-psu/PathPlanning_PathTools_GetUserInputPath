# Decisions: GetUserInputPath
<!-- Kit v0.9. Append-only: add entries at the bottom; never edit an old one. To change a decision, add a new entry that says "supersedes D###". Decisions in the words of the person who made them. -->

## Entry format

```
## D### · YYYY-MM-DD HH:MM ET · <who decided>
<What was decided.>  ← <Q-ID or S-ID it answers, if any>
Why: <reason>
Affects: <W-IDs, files, skills>
```

---

## D001 · 2026-12-24 · Sean Brennan (sbrennan@psu.edu)
Set up this repo from Claude_BrennanStarterKit with profiles core, matlab.
Why: uniform behavior across projects.
Affects: CLAUDE.md, .claude/, Documents/Claude/.

## D002 · 2026-12-24 23:00 ET · Sean Brennan (clicked in the Kit's chat, Kit Q318 and Q320; passed on by the Kit's session)
Both draft goals, G1 and G2, are right.  ← Q001
Why: not given.
Affects: work_queue.md, Goals.

## D003 · 2026-12-24 23:00 ET · Sean Brennan (as D002)
First job, "test, then fix": a small failing test first, and only what the test confirms is fixed; then running tests for the main tool, and the README.
Why: not given.
Affects: W001, W003, W004, W005, W006.

## D004 · 2026-12-24 23:00 ET · Sean Brennan (as D002)
The parking-lot tool: "Finish it". What it should save is still open (Q004).  ← Q002
Why: not given.
Affects: W002.

## D005 · 2026-12-24 23:00 ET · Sean Brennan (as D002)
Names, inputs and outputs stay as they are until RepoCensus lists the callers. The bounding-box fix changes an output, so it is tested and ready, and waits for the list.  ← Q003
Why: other repos may depend on them.
Affects: W001, W008.

## D006 · 2026-12-24, about 11:20 PM ET · Sean Brennan (clicked in this repo's chat)
The parking-lot tool saves "All kinds, one file": the person picks a kind from a list, traces it, then picks the next; one file per lot holds each area under the name of its kind; an existing file opens for editing.  ← Q004
Why: not given.
Affects: W002.
