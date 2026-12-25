# Work queue: GetUserInputPath   (updated 2026-12-24)
Next IDs: Q004 · S001 · W007 · D002 · T001 · B001 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Claude drafts them marked (draft); the user confirms.*
- **G1 (draft) Anyone at the lab can click points on a plot or a map and get back exactly what the documentation promises, in every input type.** Done when: each input type has a test that checks the returned points.
- **G2 (draft) A new user can install and use the tool from the README alone.** Done when: every file name, dependency and input type in the README matches the code.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **getUserInputPath**: the main tool, `Functions/fcn_GetUserInputPath_getUserInputPath.m`; waits while a person clicks points.
- **updateDrawing**: `Functions/fcn_GetUserInputPath_updateDrawing.m`; draws the clicked points for each input type.
- **getUserInputParkingLot**: an unfinished variant for marking the boundaries of a parking lot.
- **aabb**: axis-aligned bounding box, a rectangle set by two opposite corners.

## Priorities
*As of: 2026-12-24 22:54*
*One card per open W- or T-item, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name, Claude, or a repo. Fields and rules: skill session-handoff, cards.md.*

### #1 The bounding-box input type returns a box
*Suspected from reading, not run. The box is built from the starting points before the person clicks, and never again after.*
- **Status:** Now
- **Goal:** G1
- **What:** With `aabb`, clicking two corners seems to return just those two points, while the header and README promise a closed five-point rectangle (fcn_GetUserInputPath_getUserInputPath.m:571-578 runs before the wait at :598; README.md:188).
- **Why:** A caller that expects a rectangle gets a two-point diagonal, with no error.
- **How:** Small test: a hidden figure, the figure's click functions called by a timer at two corners, then `uiresume`; check that the result is 5 rows. If it is 2, this becomes a B-item.
- **Then:** Claude fixes it on a branch and keeps the test; Sean merges.
- **Next by:** Claude
- **Next:** Write and run the small test, once Sean gives the go.
- **Sean's part:** Light: say go, later merge
- **Duration:** Claude 10 min, Sean 5 min
- **Can start:** now
- **As of:** 2026-12-24 22:54
- **ID:** W001

### #2 Every input type of the main tool is tested without a person clicking
*The test script for the main tool runs no check today: every case sits inside `if 1==0`, since they need clicks.*
- **Status:** Now
- **Goal:** G1
- **What:** script_test_fcn_GetUserInputPath_getUserInputPath.m skips all its cases (:106, :584), even the one that needs no clicks (wrong input type, :586). The parking-lot test skips its demos too (:45). A test run reports both as passed.
- **Why:** "All tests pass" says nothing about the main tool. Only updateDrawing has running checks: 40 cases, on the type and size of the result, not on what is drawn.
- **How:** Turn on the wrong-input-type case; add cases that make the clicks by code, as in the bounding-box test.
- **Then:** Claude runs the full suite hidden and reports.
- **Next by:** Claude
- **Next:** Reuse the bounding-box test's way of clicking by code for `path` and `points`.
- **Sean's part:** Light: say go, later merge
- **Duration:** Claude 20 min, Sean 5 min
- **Can start:** after the bounding-box test exists
- **As of:** 2026-12-24 22:54
- **ID:** W003

### #3 Drawing on a figure that already has a legend works and leaves nothing behind
*Suspected from reading, not run. The end of the function carries a "URHERE" mark, so this part may be unfinished.*
- **Status:** Now
- **Goal:** G1
- **What:** When the figure already has data and a legend, the tool copies the legend alone into a hidden figure (fcn_GetUserInputPath_getUserInputPath.m:395-401, :1165-1169). As Claude recalls, MATLAB refuses to copy a legend without its axes. The hidden figure is also never closed.
- **Why:** The tool may stop with an error on just the figures people want to draw on.
- **How:** Small test: a hidden figure with a line and a legend, then call the tool with a timer that ends the wait; check for an error, the legend afterwards, and the number of figures.
- **Then:** If it fails, it becomes a B-item and Claude fixes it on a branch.
- **Next by:** Claude
- **Next:** Write and run the small test, once Sean gives the go.
- **Sean's part:** Light: say go, later merge
- **Duration:** Claude 10 min, Sean 5 min
- **Can start:** now
- **As of:** 2026-12-24 22:54
- **ID:** W004

### #4 The parking-lot tool either works or is retired
*The file was made from the main tool on 2026-02-26 and seems to have been left partway.*
- **Status:** Waiting
- **Goal:** G1
- **What:** getUserInputParkingLot uses two variables it never sets: `cellArrayOfVariablesToLoad` (:236) when the file exists, and `pathXY` (:251) when it does not. It also never puts the clicked points into what it saves (:238, :381).
- **Why:** As read, it cannot finish a run, and if only the errors were fixed it would save an empty list over the user's file.
- **How:** Depends on Sean's answer: finish it, move it to `Functions/DEPRECATED/`, or leave it with a note.
- **Then:** Claude does what the answer says, on a branch.
- **Next by:** Sean
- **Next:** Answer Q002.
- **Sean's part:** Light: one answer
- **Duration:** Claude 5 to 20 min by the answer, Sean 2 min
- **Can start:** after Q002
- **Waits on:** Q002, what the parking-lot tool should become
- **As of:** 2026-12-24 22:54
- **ID:** W002

### #5 The README matches the code
*The README was adapted from other repos and still carries parts of them.*
- **Status:** Now
- **Goal:** G2
- **What:** Wrong or missing: the demo is called `script_demo_Laps` (README.md:123-124); `directedpath` and `onesidedsegment` are missing (:102, :171, :221); three of five libraries are missing (:144-148); it says library zip files are included, and none are (:152); it says MATLAB 2020b or higher while the demo expects 2025 (:115, script_demo_GetUserInputPath.m:568-584); the box has "four" points in one place and five in another (:188, :280); captions for patch and aabb describe points mode (:263, :276); a link starts `hhttps` (:346).
- **Why:** A new user cannot start: the named demo does not exist.
- **How:** Fix the content only, keep the layout and voice.
- **Then:** Sean reviews and merges.
- **Next by:** Claude
- **Next:** Draft the README corrections on a branch, once Sean gives the go.
- **Sean's part:** Light: say go, read the changes
- **Duration:** Claude 5 min, Sean 10 min
- **Can start:** now; the box lines after the bounding-box test
- **As of:** 2026-12-24 22:54
- **ID:** W005

### #6 The figure number does what the function headers say
*Small mismatches between the headers and the code, found by reading.*
- **Status:** Someday
- **Goal:** G1
- **What:** updateDrawing reads its figure number and never uses it: it draws on whatever axes are current (fcn_GetUserInputPath_updateDrawing.m:168-174, :201), also when given -1, which the header says makes no figure. getUserInputPath looks for -1 in the third input, which is the input type (:260), so -1 as the figure number goes on to `figure(-1)` (:376).
- **Why:** Points can be drawn on the wrong figure, with no message.
- **How:** Small test: two hidden figures, the second one current, call updateDrawing with the first one's number, and see where the line lands.
- **Then:** Fix the code or the header. Two tests pass -1 and expect a plot (script_test_fcn_GetUserInputPath_updateDrawing.m:717-720), so they would change too.
- **Next by:** Claude
- **Next:** Write the small test when the cards above are done.
- **Sean's part:** Unattended: nothing until the merge
- **Duration:** Claude 10 min, Sean 2 min
- **Can start:** someday
- **As of:** 2026-12-24 22:54
- **ID:** W006

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- **Q001** (Claude to Sean, 2026-12-24): Are these the right goals for the GetUserInputPath repo: G1, every input type returns what the documentation promises, checked by tests; G2, a new user can install and use the tool from the README alone? (A) Yes, both: the "(draft)" marks come off. (B) Only G1: the README card goes to Someday. (C) Other goals: Sean names them.
- **Q002** (Claude to Sean, 2026-12-24): What should become of `fcn_GetUserInputPath_getUserInputParkingLot`, the unfinished tool for marking parking-lot boundaries, which as read cannot finish a run? (A) Move it and its test to `Functions/DEPRECATED/`: no one can be using it as it is. (B) Finish it: Sean says what it should save, and Claude writes it. (C) Leave it, with a note in its header that it is unfinished. (W002)
- **Q003** (Claude to Sean, 2026-12-24): Which other repos call `fcn_GetUserInputPath_getUserInputPath`? Changing what the bounding-box type returns could affect them. (A) Claude asks the RepoCensus repo by a change request. (B) Sean names them. (C) None that Sean knows of: Claude goes ahead without checking.

### Tests to run
*T-step ranges and the design file they are in.*
- none

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- none confirmed; suspected from reading: W001, W004, W006

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- none

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*

## Finished (newest first)
- 2026-12-24 First session (skill bc-setup): `CLAUDE.md` filled in from the repo, kit files committed.
- 2026-12-24 Project set up from Claude_BrennanStarterKit (core, matlab).
