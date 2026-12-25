# Demo: click a path of your own

*Script `DemoScripts/script_demo_GetUserInputPath_tryIt.m`; one panel of instructions, then `fcn_GetUserInputPath_getUserInputPath` itself. Menu option 4 of `script_demo_GetUserInputPath`. DRAFT: not yet seen by Sean Brennan.*

## How to run it

After `script_demo_GetUserInputPath` has run once (it sets the path), type:
```
script_demo_GetUserInputPath_tryIt
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 1 | The mouse actions and keys | Closing this panel opens the figure to click in |

Then click a path, and press Return. The points are in the variable `pathXY`.

## The idea

```
pathXY = fcn_GetUserInputPath_getUserInputPath([], 10001);
```

## The last panel

![A table of the mouse actions and keys](../Images/DemoExplanation_tryIt_lastPanel.png)

## Try this

- Plot something in a figure first, and give its number as the second input: the function draws on top, and leaves your plot as it was.

## Where it is tested

`Functions/script_test_fcn_GetUserInputPath_getUserInputPath.m`.
