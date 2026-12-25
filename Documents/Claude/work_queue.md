# Work queue: GetUserInputPath   (updated 2026-12-24)
Next IDs: Q005 · S001 · W009 · D007 · T002 · B005 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Confirmed by Sean, 2026-12-24 (D002).*
- **G1 Anyone at the lab can click points on a plot or a map and get back exactly what the documentation promises, in every input type.** Done when: each input type has a test that checks the returned points.
- **G2 A new user can install and use the tool from the README alone.** Done when: every file name, dependency and input type in the README matches the code.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **getUserInputPath**: the main tool, `Functions/fcn_GetUserInputPath_getUserInputPath.m`; waits while a person clicks points.
- **updateDrawing**: `Functions/fcn_GetUserInputPath_updateDrawing.m`; draws the clicked points for each input type.
- **getUserInputParkingLot**: the tool for tracing the areas of a parking lot, by kind, into one file.
- **aabb**: axis-aligned bounding box, a rectangle set by two opposite corners.

## Priorities
*As of: 2026-12-24, about 23:30*
*One card per open W- or T-item, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name, Claude, or a repo. Fields and rules: skill session-handoff, cards.md.*

### #1 The parking-lot tool is pleasant to use
*The tool is finished and its results are tested by code. How the windows look and feel has been seen by nobody: all runs were hidden.*
- **Status:** Now
- **Goal:** G1
- **What:** Sean traces two or three areas with getUserInputParkingLot and judges the list window and the order of steps (T001).
- **Why:** Claude cannot judge whether the list of 37 kinds is easy to use, or whether switching between two windows is annoying.
- **How:** The steps are under "Tests to run".
- **Then:** Claude changes what Sean dislikes, before the merge.
- **Next by:** Sean
- **Next:** Do T001.
- **Sean's part:** Light: about 5 minutes at the screen
- **Duration:** Claude 0 min, Sean 5 min
- **Can start:** now
- **As of:** 2026-12-24, about 23:30
- **ID:** T001

### #2 The bounding-box input type returns a box, and no other repo breaks from it
*Confirmed by a test (B001), fixed and tested on the branch. The fix changes an output, so it waits for the list of callers (D005).*
- **Status:** Blocked
- **Goal:** G1
- **What:** With `aabb`, the main tool now returns the closed five-point box instead of the two clicked corners, and the four corners as second output.
- **Why:** A repo that worked around the old two-corner output could break.
- **How:** Compare each caller that RepoCensus lists with the new output.
- **Then:** Claude tells Sean which callers, if any, need a change, then the batch is ready for one merge.
- **Next by:** RepoCensus
- **Next:** Answer REQ_GetUserInputPath_W008.
- **Sean's part:** Unattended: nothing until the merge
- **Duration:** Claude 5 min, Sean 0 min
- **Can start:** when RepoCensus answers
- **Waits on:** the list of callers, asked for in W008
- **As of:** 2026-12-24 23:12
- **ID:** W001

### #3 The callers of this repo's functions are known
*Asked on 2026-12-24: which repos call the five functions, and which use the bounding-box type.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Waiting on RepoCensus: REQ_GetUserInputPath_W008.
- **Why:** No name, input or output may change before the callers are known (D005).
- **How:** RepoCensus answers with a receipt in this repo's mailbox; the start-up text shows it.
- **Then:** Claude fills in "Repos that call this one" in `CLAUDE.md`.
- **Next by:** RepoCensus
- **Next:** Take the request.
- **Sean's part:** Unattended: nothing
- **Duration:** Claude 5 min, Sean 0 min
- **Can start:** when RepoCensus answers
- **Waits on:** RepoCensus
- **As of:** 2026-12-24 23:12
- **ID:** W008

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- none

### Tests to run
*T-step ranges and the design file they are in.*
- **T001** (for Sean): is the parking-lot tool pleasant to use? In Sean's MATLAB, on this branch, from the repo root:
  1. Run `script_demo_GetUserInputPath` once, to set the path (it goes online and may update the libraries), and press Return in its figure.
  2. Run `fcn_GetUserInputPath_getUserInputParkingLot(fullfile(tempdir,'tryLot.mat'))`. It writes only to the temporary folder.
  3. Trace two or three areas, then pick one of them again to change it, then press Finish.
  4. Judge: is the list of 37 kinds easy to use? Is going back and forth between the two windows acceptable? Is it clear which area is being traced (the name is in the window's title bar)?

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- none

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- none

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*
- **B001** (W001), closed 2026-12-24. Symptom: `aabb` returned the two clicked corners. Cause: the box was built before the wait for clicks, never after. Fix: built after the wait; while clicking, only two corners are kept. Guard: BUG cases 90001 and 90002 of script_test_fcn_GetUserInputPath_getUserInputPath.
- **B002** (W004), closed 2026-12-24. Symptom: error "A legend must be copied with its associated axes" on a figure that already had a legend. Cause: the legend was copied alone into a hidden figure. Fix: its contents and settings are saved, and it is made again at the end; it uses the legend's undocumented `PlotChildren`, the only record of which lines are listed. Guard: BUG case 90003 of the same script.
- **B003** (W006), closed 2026-12-24. Symptom: updateDrawing drew in the current figure, not the one asked for. Cause: figNum was read and never used. Fix: draws in the axes of figure figNum. Guard: BUG cases 90001 and 90002 of script_test_fcn_GetUserInputPath_updateDrawing.
- **B004** (W007), closed 2026-12-24. Symptom: a figure with an existing plot lost its title and subtitle. Cause: the tool's instructions were written over them and left there. Fix: both are saved and put back. The axis limits still stay fixed afterwards, so that the user's zoom is kept. Guard: BUG case 90004 of script_test_fcn_GetUserInputPath_getUserInputPath.

## Finished (newest first)
*On branch claude/2026-12-24-kit-add, not merged yet; commits: see git log.*
- 2026-12-24 W002: the parking-lot tool is finished as Sean chose (D006), with 7 test cases. Two list entries corrected: `asphault...` is now `asphaltSurfaceBoundaries`, and the second `raisedEntryExitKiosk_physical` is gone.
- 2026-12-24 W007: a figure with an existing plot keeps its title (B004).
- 2026-12-24 W005: README corrected: demo name, six input types, five libraries, MATLAB release, captions, links.
- 2026-12-24 W003: the main tool has 12 running test cases, with clicks and keys made by a timer; every input type is covered.- 2026-12-24 W006: updateDrawing draws in the figure it is given (B003); the main tool's header now says that -1 cannot be used.
- 2026-12-24 W004: the tool works on a figure that already has a legend (B002).
- 2026-12-24 First session (skill bc-setup): `CLAUDE.md` filled in from the repo, kit files committed.
- 2026-12-24 Project set up from Claude_BrennanStarterKit (core, matlab).
