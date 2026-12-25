# Demo: trace the areas of a parking lot into one file

*Script `DemoScripts/script_demo_GetUserInputPath_parkingLot.m`; it shows `fcn_GetUserInputPath_getUserInputParkingLot`. Menu option 3 of `script_demo_GetUserInputPath`. The parking lot is a made-up drawing. DRAFT: not yet seen by Sean Brennan.*

## How to run it

After `script_demo_GetUserInputPath` has run once (it sets the path), type:
```
script_demo_GetUserInputPath_parkingLot
```
To open it at a panel, for example panel 4:
```
demoStartPanel = 4; script_demo_GetUserInputPath_parkingLot
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: each area recorded by its kind, in one file | |
| 2 of 6 | The setup: a lot with a crosswalk and a speed bump | |
| 3 of 6 | The outer boundary, click by click (5 steps) | The last click is back on the first corner, which closes the area |
| 4 of 6 | The crosswalk (5 steps) | The area traced before stays in view |
| 5 of 6 | The speed bump (5 steps) | |
| 6 of 6 | The summary: three areas | The file holds one field per area |

## The idea

Give the name of the file; pick a kind of area from the list, trace it, and pick the next, until "Finish":

```
fileName = fullfile(pwd,'Data','myParkingLot.mat');
pathXY = fcn_GetUserInputPath_getUserInputParkingLot(fileName, 1);

load(fileName);                                  % gives parkingLotBoundaries
parkingLotBoundaries.parkingLotOuterBoundaries   % the points of one area
```

## The last panel

![A drawing of a parking lot with its outer boundary, crosswalk and speed bump outlined in three colors](../Images/DemoExplanation_parkingLot_lastPanel.png)

## Try this

- Run the function again with the same file name: the areas are shown, and picking one opens it for changes.

## Where it is tested

`Functions/script_test_fcn_GetUserInputPath_getUserInputParkingLot.m`. Case 20008 replays this demo's clicks.
