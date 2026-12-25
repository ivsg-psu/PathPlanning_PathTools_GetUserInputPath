# Work queue: GetUserInputPath   (updated 2026-12-25)
Next IDs: Q006 · S001 · W012 · D009 · T003 · B006 · L001 · R001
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
*As of: 2026-12-25 01:19*
*One card per open W- or T-item, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name, Claude, or a repo. Fields and rules: skill session-handoff, cards.md.*

### #1 The parking-lot tool is pleasant to use
*The tool is finished and its results are tested by code. How the windows look and feel has been seen by nobody: all runs were hidden.*
- **Status:** Now
- **Goal:** G1
- **What:** Sean traces two or three areas with getUserInputParkingLot and judges the list window and the order of steps (T001).
- **Why:** Claude cannot judge whether the list of 37 kinds is easy to use, or whether switching between two windows is annoying.
- **How:** The steps are under "Tests to run".
- **Then:** Claude changes what Sean dislikes, on a new branch.
- **Next by:** Sean
- **Next:** Do T001.
- **Sean's part:** Light: about 5 minutes at the screen
- **Duration:** Claude 0 min, Sean 5 min
- **Can start:** now
- **As of:** 2026-12-25 01:19
- **ID:** T001

### #2 The four demos show the tool well
*Written as drafts in the night of 2026-12-25, and checked by code only. Pictures: Documents/Documentation_GetUserInputPath_review_2026_12_25.md.*
- **Status:** Now
- **Goal:** G2
- **What:** Sean watches the four demos from the menu and judges the pace, the words and the pictures (T002).
- **Why:** The demos are the first thing a new user sees, and nobody has seen them on a screen.
- **How:** The steps are under "Tests to run".
- **Then:** Claude changes what Sean dislikes and takes the "DRAFT" lines out of the demos and their explanation files.
- **Next by:** Sean
- **Next:** Do T002.
- **Sean's part:** Light: about 5 minutes at the screen
- **Duration:** Claude 10 min, Sean 5 min
- **Can start:** now
- **As of:** 2026-12-25 01:08
- **ID:** T002

### #3 Other repos get the fixes, through a release
*The fixes are on `main` since 2026-12-25. Other repos install the newest release, which is still the one of 2026-06-27, with the bugs.*
- **Status:** Waiting
- **Goal:** G1
- **What:** A release of GetUserInputPath, with notes for its users.
- **Why:** Until then, HandTrace and every other repo that installs this library still gets the old code.
- **How:** Claude writes the release notes in one copy/paste box and moves the full notes to the release notes file; Sean publishes the release on GitHub.
- **Then:** HandTrace and PlotVehicle get the fixes at their next install.
- **Next by:** Sean
- **Next:** Answer Q005, when to release.
- **Sean's part:** Light: one answer, then about 5 minutes on GitHub
- **Duration:** Claude 10 min, Sean 5 min
- **Can start:** after Q005
- **Waits on:** Q005, when to release
- **As of:** 2026-12-25 01:19
- **ID:** W011

### #4 HandTrace works with the five-point box
*The box fix (B001) changes what HandTrace gets. This repo's tests show that HandTrace's way of using the box gives the same box; HandTrace has not checked its own side.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Waiting on HandTrace: REQ_GetUserInputPath_W001.
- **Why:** HandTrace may have code or saved files that expect exactly two rows.
- **How:** HandTrace answers with a receipt in this repo's mailbox.
- **Then:** If HandTrace needs a change, it makes it before moving to the release.
- **Next by:** HandTrace
- **Next:** Take the request.
- **Sean's part:** Unattended: nothing
- **Duration:** Claude 5 min, Sean 0 min
- **Can start:** when HandTrace answers
- **Waits on:** HandTrace
- **As of:** 2026-12-25 01:08
- **ID:** W001

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- **Q005** (Claude to Sean, 2026-12-25): When should GetUserInputPath be released, so that other repos get the fixes? A release also gives HandTrace the five-point box, which HandTrace has not checked yet. (A) After T001 and T002, the two tests at the screen, and HandTrace's answer. (B) Now: Claude writes the release notes at once. (W011)

### Tests to run
*T-step ranges and the design file they are in.*
- **T001** (for Sean): is the parking-lot tool pleasant to use? In Sean's MATLAB, from the repo root:
  1. Run `script_demo_GetUserInputPath` once, to set the path (it goes online and updates the libraries), and close its menu with q.
  2. Run `fcn_GetUserInputPath_getUserInputParkingLot(fullfile(tempdir,'tryLot.mat'))`. It writes only to the temporary folder.
  3. Trace two or three areas, then pick one of them again to change it, then press Finish.
  4. Judge: is the list of 37 kinds easy to use? Is going back and forth between the two windows acceptable? Is it clear which area is being traced (the name is in the window's title bar)?
- **T002** (for Sean): do the four demos show the tool well? In Sean's MATLAB, from the repo root:
  1. Run `script_demo_GetUserInputPath`, and press Enter in the menu for each demo.
  2. Judge: is the pace right? Are the words clear to a new student? Is anything too small or in the way?
  3. In demo 4, click a path of your own: does it feel right, also when another window was clicked just before?

### Set aside for Sean
- none left (the installer was run with Sean's go-ahead, D008)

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
- **B005**, closed 2026-12-25. Symptom: a new test for the insert key failed in one run and passed in the next. With another figure as the current one, a click landed in the wrong place or was lost. Cause: the mouse position and the limits were read from `gca`, the current axes of any figure. Fix: always the axes being clicked in; every plotting call names its axes. Guard: BUG case 90005 of script_test_fcn_GetUserInputPath_getUserInputPath.

## Finished (newest first)
- 2026-12-25 W009: Sean merged claude/2026-12-24-kit-add into `main` (pull request 1, 9985b1b), with every item below.
- 2026-12-25 W010: template v1.10: bootstrap v1.8, `dependencies.json`, the demo menu, four draft demos with explanation files, release notes in their own file. The installer ran without errors in a fresh copy (D008).
- 2026-12-25 W008: RepoCensus listed the callers: HandTrace, PlotVehicle, and CodeExercises with its own copy. Private repos were not searched.
- 2026-12-24 W002: the parking-lot tool is finished as Sean chose (D006), with 7 test cases. Two list entries corrected: `asphault...` is now `asphaltSurfaceBoundaries`, and the second `raisedEntryExitKiosk_physical` is gone.
- 2026-12-24 W007: a figure with an existing plot keeps its title (B004).
- 2026-12-24 W005: README corrected: demo name, six input types, five libraries, MATLAB release, captions, links.
- 2026-12-24 W003: the main tool has 12 running test cases, with clicks and keys made by a timer; every input type is covered.
- 2026-12-24 W006: updateDrawing draws in the figure it is given (B003); the main tool's header now says that -1 cannot be used.
- 2026-12-24 W004: the tool works on a figure that already has a legend (B002).
- 2026-12-24 First session (skill bc-setup): `CLAUDE.md` filled in from the repo, kit files committed.
- 2026-12-24 Project set up from Claude_BrennanStarterKit (core, matlab).
