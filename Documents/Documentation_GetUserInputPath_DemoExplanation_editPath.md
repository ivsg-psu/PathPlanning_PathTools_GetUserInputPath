# Demo: change a path while clicking

*Script `DemoScripts/script_demo_GetUserInputPath_editPath.m`; it shows the keys and mouse actions of `fcn_GetUserInputPath_getUserInputPath`. Menu option 2 of `script_demo_GetUserInputPath`. DRAFT: not yet seen by Sean Brennan.*

## How to run it

After `script_demo_GetUserInputPath` has run once (it sets the path), type:
```
script_demo_GetUserInputPath_editPath
```
To open it at a panel, for example panel 3:
```
demoStartPanel = 3; script_demo_GetUserInputPath_editPath
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 7 | The goal, and a path of four points | The points were given as starting points |
| 2 of 7 | `i`: a point is inserted at the mouse | It goes into the nearest segment, not at the end |
| 3 of 7 | Dragging a point | Only that point moves |
| 4 of 7 | `d`: a point is deleted | The one closest to the mouse |
| 5 of 7 | The minus key | It removes the last point, wherever the mouse is |
| 6 of 7 | A right-click, then two clicks (3 steps) | The clicks after the gap start a new part |
| 7 of 7 | The summary: the start and the end | The gap is a `[NaN NaN]` row in the result |

## The idea

A path can be opened again for changes by giving it as the first input:

```
startingXY = [1 2; 4 3; 7 2; 9 4];
pathXY = fcn_GetUserInputPath_getUserInputPath(startingXY, 1, 'path');
```

## The last panel

![The path at the start, in grey, and the changed path in red, in two parts with a gap between](../Images/DemoExplanation_editPath_lastPanel.png)

## Try this

- Give the returned `pathXY` back as `startingXY`, and go on where you stopped.

## Where it is tested

`Functions/script_test_fcn_GetUserInputPath_getUserInputPath.m`, cases 20016, 20020 and 20021. Case 20022 replays this demo's actions.
