# Demo: the same three clicks, in six input types

*Script `DemoScripts/script_demo_GetUserInputPath_inputTypes.m`; it shows what `fcn_GetUserInputPath_getUserInputPath` draws and returns in each input type. Menu option 1 of `script_demo_GetUserInputPath`. DRAFT: not yet seen by Sean Brennan.*

## How to run it

After `script_demo_GetUserInputPath` has run once (it sets the path), type:
```
script_demo_GetUserInputPath_inputTypes
```
To open it at a panel, for example panel 3:
```
demoStartPanel = 3; script_demo_GetUserInputPath_inputTypes
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 4 | The goal: what each input type draws and returns | |
| 2 of 4 | The three clicks, numbered | The same three are used for every type |
| 3 of 4 | Each type in turn (6 steps), with the points it returned | `path`, `points`, `patch` and `directedpath` return the same three points; only the drawing differs |
| 4 of 4 | The summary: all six side by side | `aabb` and `onesidedsegment` are set by two points, so the third click moved the second one |

## The idea

The input type is the third input. It sets what is drawn while clicking, and for two types also what comes back:

```
figNum = 1;
pathXY = fcn_GetUserInputPath_getUserInputPath([], figNum, 'aabb');
```

- `aabb` returns the closed box: its four corners, then the first corner again (5 points).
- `onesidedsegment` returns two points per segment; the arrow is on the left side, going from the first point to the second.

## The last panel

![Six small plots of the same three clicks: a path, separate points, a filled triangle, a box, a path of arrows, and a line with an arrow at its left side](../Images/DemoExplanation_inputTypes_lastPanel.png)

## Try this

- Run the function yourself with `'patch'`, and right-click between two groups of clicks: each group becomes its own area.

## Where it is tested

`Functions/script_test_fcn_GetUserInputPath_getUserInputPath.m`, cases 20011 to 20015 and 90001. Case 20022 replays this demo's clicks.
