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

## D007 · 2026-12-25 00:35 ET · Sean Brennan (in the Kit's chat; passed on by the Kit's session)
Unattended work through the night: "make sure that their respective repos are consistent with the template that the demonstration items have been developed at least to draft form ... let's hold off on the merges until after Sean returns. Each commit can be added to the same merge."
Why: Sean is away.
Affects: W009, W010.

## D008 · 2026-12-25 00:57 ET · Sean Brennan (in this repo's chat)
"go ahead and run the real installer"
Why: it downloads files, so Claude had set it aside for Sean.
Affects: W010.

## D009 · 2026-12-26 04:31 ET · Sean Brennan
The parking-lot tool will be redone, later: "T001 fail. Difficult to use and big departure from previous concept. We will need to redo this, and add this as a card item for the future."  Supersedes D006 (its way of picking kinds from a list).
Why: as quoted.
Affects: W012, T001.

## D010 · 2026-12-26 04:31 ET · Sean Brennan
A release right after the merge: "after the merge, let's do a release".  ← Q006
Why: not given.
Affects: W011.
