# Review page: GetUserInputPath, 2026-12-24 and 25

*For Sean Brennan. What changed on branch `claude/2026-12-24-kit-add`, with a picture of each new demo's last panel. Nothing here has been seen on a screen by a person: every run was hidden.*

## Look at first

1. **T002, the four demos** (about 5 minutes): run `script_demo_GetUserInputPath` and press Enter for each demo. Judge the pace, the words and the pictures.
2. **T001, the parking-lot tool** (about 5 minutes): is the list of 37 kinds, and going back and forth between two windows, pleasant to use?

The steps of both are in `Documents/Claude/work_queue.md`.

## 1. Bugs found and fixed

Each was first shown by a test that failed.

| Bug | What happened | Now |
|---|---|---|
| B001 | The bounding-box type returned the two clicked corners | Returns the closed box, five points, as its header says |
| B002 | Error on a figure that already had a legend | Works, and the legend is put back |
| B003 | `updateDrawing` drew in the current figure, not the one asked for | Draws in the figure asked for |
| B004 | A figure with a plot lost its title | The title is put back |
| B005 | With another figure as the current one, a click landed in the wrong place or was lost | The position always comes from the axes clicked in |

**B001 changes an output.** RepoCensus found one public repo that can use it, HandTrace. The way HandTrace uses the box (store it, draw it, give it back as starting points) gives the same box with the old two corners and the new five points (test case 20019). HandTrace has a request to check its side. Private repos were not searched.

## 2. The demos (drafts)

### Demo 1: the same three clicks, in six input types

![Six small plots of the same three clicks, one per input type](../Images/DemoExplanation_inputTypes_lastPanel.png)

### Demo 2: change a path while clicking

![The path at the start in grey, and after the changes in red](../Images/DemoExplanation_editPath_lastPanel.png)

### Demo 3: trace the areas of a parking lot into one file

![A parking lot with three traced areas](../Images/DemoExplanation_parkingLot_lastPanel.png)

### Demo 4: try it

This panel is followed by the tool itself, so that a person can click a path.

![A table of the mouse actions and keys](../Images/DemoExplanation_tryIt_lastPanel.png)

Demos 1 to 3 show recorded clicks (`Data/README_DATA.md`). The tests replay them through the real functions, so a demo cannot show something the tool no longer does.

## 3. Template v1.10

- The bootstrap block is a byte-for-byte copy of the Templates repo's (line endings aside).
- The libraries are in `dependencies.json`: PathClass and PlotRoad. The old list also named GPSClass, which PlotRoad brings along, and BreakDataIntoLaps, which nothing here needs.
- This repo's functions no longer call DebugTools.
- The notes of earlier releases moved, word for word, to `Documentation_GetUserInputPath_ReleaseNotes.md`.
- **The installer** ran in a fresh copy of the repo, as after a new clone, with Sean's go-ahead. It installed DebugTools_2026_12_24, PathClass_v2026_06_01, PlotRoad_v2026_12_24 and GPSClass_v2023_06_29 without errors. The libraries in the repo's own `Utilities/` are still the older ones; the next run of the demo updates them.

## 4. Tests (hidden, R2025b)

| Test script | Cases passed |
|---|---|
| getUserInputPath | 30 of 30 |
| updateDrawing | 53 of 53 |
| getUserInputParkingLot | 22 of 22 |
| demoPanels, demoMenu, demoIcon (from Templates) | 59, 27 and 15 of the same |

The first three also passed with the newly installed libraries, before the B005 fix. That fix does not touch any library call.

## 5. Not checked

- Anything on a screen: colours, sizes, pace, where windows open.
- Real mouse clicks. The tests call the same functions a click calls, but the clicks come from a timer.
- The release check (`fcn_DebugTools_testRepoForRelease`), which belongs to a release.
