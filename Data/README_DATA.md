# README_DATA.md
Last update: 2026-12-25 by S. Brennan (drafted with Claude)

IVSG template: README_DATA v1.0 (2026-11-29)

## demoRecordings_GetUserInputPath.mat

The clicks that the demos in `DemoScripts/` show, and what the functions returned for them. Made on 2026-12-25 with the functions of this repo; the clicks were made by a timer, not by a person. Because a click lands on a whole screen pixel, the points differ slightly from the round numbers aimed at (2.003 for 2).

| Variable | What it holds |
|---|---|
| `inputTypeRecordings` | One element per input type, all with the same three clicks |
| `editRecordings` | One element per action on a path; each holds all the actions up to then |
| `parkingLotRecording` | Three areas of a made-up parking lot |

The first two are structure arrays with the fields `InputType`, `StartingXY` (the points given at the start), `Actions` (one row per action: what was done, and where the mouse was) and `PathXY` (what `fcn_GetUserInputPath_getUserInputPath` returned). `parkingLotRecording` has the fields `Steps` (the area picked, and its clicks), `ParkingLotBoundaries` (what `fcn_GetUserInputPath_getUserInputParkingLot` saved) and `PathXY` (what it returned).

**How it is checked:** the test scripts of the two functions replay these clicks and compare the results (cases 20022 and 20008). If a function is changed on purpose so that these cases fail, the recordings must be made again.

## Other files

`answersSoFar_GetUserInputPath_demo.mat`, if present, is the demo menu's memory of which demos were shown. It is not part of the repo (it is in `.gitignore`).
