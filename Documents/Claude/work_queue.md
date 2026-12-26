# Work queue: GetUserInputPath   (updated 2026-12-26)
Next IDs: Q008 · S001 · W013 · D011 · T003 · B006 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Confirmed by Sean, 2026-12-24 (D002).*
- **G1 Anyone at the lab can click points on a plot or a map and get back exactly what the documentation promises, in every input type.** Done when: each input type has a test that checks the returned points.
- **G2 A new user can install and use the tool from the README alone.** Done when: every file name, dependency and input type in the README matches the code.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **getUserInputPath**: the main tool, `Functions/fcn_GetUserInputPath_getUserInputPath.m`; waits while a person clicks points.
- **updateDrawing**: `Functions/fcn_GetUserInputPath_updateDrawing.m`; draws the clicked points for each input type.
- **getUserInputParkingLot**: the tool for tracing the areas of a parking lot, by kind, into one file; to be redesigned.
- **aabb**: axis-aligned bounding box, a rectangle set by two opposite corners.

## Priorities
*As of: 2026-12-26 04:32*
*One card per topic, with its W- and T-items inside, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name or Claude. Fields and rules: skill session-handoff, cards.md.*

### #1 The parking-lot tool is easy to use
*Sean tried the tool of 2026-12-24 and turned it down: "Difficult to use and big departure from previous concept." It works as tested, but will be redesigned. The README and its header say so.*
- **Status:** Someday
- **Goal:** G1
- **What:** A new design for getUserInputParkingLot, closer to the previous concept.
- **Why:** The lab needs a tool for marking parking lots that people want to use; this one goes back and forth between two windows, with a list of 37 kinds.
- **How:** Design first, on paper: Sean says which previous concept is meant (Q007) and what was good about it; Claude draws the layout as pictures for Sean to judge before writing any code.
- **Then:** Failing tests, the new tool, its demo (demo 3 shows the present one), and Sean's test at the screen.
- **Next by:** Sean
- **Next:** Answer Q007 when this work starts.
- **Sean's part:** Heavy: the concept, and judging the layouts
- **Duration:** Claude 60 min, Sean 30 min
- **Can start:** someday
- **As of:** 2026-12-26 04:32
- **W-items:**
  - W012 (Claude, waiting): the parking-lot tool is redesigned; next: read the previous concept Sean names; Resumes when: Sean answers Q007

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- **Q007** (Claude to Sean, 2026-12-26; not urgent, for the start of the redesign): Which previous concept should the new parking-lot tool of GetUserInputPath follow? (A) HandTrace's menus, which let a person trace one category after another (a guess from the names of its functions; Claude has not read them). (B) The first version of `fcn_GetUserInputPath_getUserInputParkingLot`, of 2026-02-26: one figure to click in, no second window. (C) Another one: Sean names it. (W012)

### Tests to run
*T-step ranges and the design file they are in.*
- none

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- none

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- none

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*
- **W012**, what there is to build on: the present tool's tests, its file format (one structure, `parkingLotBoundaries`, one field per kind) and its list of kinds (`fcn_INTERNAL_listAreaNames`). What failed at the screen: T001, below.
- **T001**, failed 2026-12-26 (Sean, 4:31 AM): "T001 fail. Difficult to use and big departure from previous concept. We will need to redo this".
- **W001**, the box fix and HandTrace: HandTrace has the request REQ_GetUserInputPath_W001 to check its own side. This repo's tests show that HandTrace's way of using the box gives the same box (case 20019).
- **B001** (W001), closed 2026-12-24. Symptom: `aabb` returned the two clicked corners. Cause: the box was built before the wait for clicks, never after. Fix: built after the wait; while clicking, only two corners are kept. Guard: BUG cases 90001 and 90002 of script_test_fcn_GetUserInputPath_getUserInputPath.
- **B002** (W004), closed 2026-12-24. Symptom: error "A legend must be copied with its associated axes" on a figure that already had a legend. Cause: the legend was copied alone into a hidden figure. Fix: its contents and settings are saved, and it is made again at the end; it uses the legend's undocumented `PlotChildren`, the only record of which lines are listed. Guard: BUG case 90003 of the same script.
- **B003** (W006), closed 2026-12-24. Symptom: updateDrawing drew in the current figure, not the one asked for. Cause: figNum was read and never used. Fix: draws in the axes of figure figNum. Guard: BUG cases 90001 and 90002 of script_test_fcn_GetUserInputPath_updateDrawing.
- **B004** (W007), closed 2026-12-24. Symptom: a figure with an existing plot lost its title and subtitle. Cause: the tool's instructions were written over them and left there. Fix: both are saved and put back. The axis limits still stay fixed afterwards, so that the user's zoom is kept. Guard: BUG case 90004 of script_test_fcn_GetUserInputPath_getUserInputPath.
- **B005**, closed 2026-12-25. Symptom: a new test for the insert key failed in one run and passed in the next. With another figure as the current one, a click landed in the wrong place or was lost. Cause: the mouse position and the limits were read from `gca`, the current axes of any figure. Fix: always the axes being clicked in; every plotting call names its axes. Guard: BUG case 90005 of script_test_fcn_GetUserInputPath_getUserInputPath.

## Finished (newest first)
- 2026-12-26 W011: the release GetUserInputPath_v2026_12_26 is prepared. Closed at Sean's word before the merge and the release themselves, which were the only steps left (4:33 AM). To check that it was published: GitHub, Releases.
- 2026-12-26 W001: the bounding-box type returns the box, on `main` since 9985b1b; HandTrace was asked to check its side.
- 2026-12-26 T001: the parking-lot tool failed Sean's test; the redesign is W012.
- 2026-12-25 T002: the four demos pass (Sean, 1:25 AM: "T002 passes"). Their "DRAFT" lines are out.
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
