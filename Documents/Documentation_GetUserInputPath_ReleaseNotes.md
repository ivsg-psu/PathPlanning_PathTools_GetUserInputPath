# GetUserInputPath: release notes

*The full notes of each release, oldest first, moved word for word from the revision history of `script_demo_GetUserInputPath.m`. "(new release)" marks where a release was made. The release in progress is written in the demo script until it is released.*

| Release on GitHub | Made after the entry of |
|---|---|
| GetUserInputPath_v2026_02_12 | 2026_02_12 |
| GetUserInputPath_v2026_02_13 | 2026_02_13 |
| GetUserInputPath_v2026_03_06 | 2026_03_06 |
| GetUserInputPath_v2026_05_20 | 2026_05_20 |
| GetUserInputPath_v2026_06_10 | 2026_06_10 |
| GetUserInputPath_v2026_06_27 | 2026_06_27 (the first of the two) |
| GetUserInputPath_v2026_12_26 | 2026_12_26 |

```matlab
% 2026_02_12 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_GetUserInputPath
%   % * First creation of the repo in standard form
%   % * Added automatic release check section
%
% (new release)
%
% 2026_02_13 by Sean Brennan, sbrennan@psu.edu
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Updated to support panning with mouse without interrupting point
%   %   capture
%
% (new release)
%
% 2026_03_06 by Sean Brennan, sbrennan@psu.edu
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Updated to support point deletion
%   % * Updated to support point insertion
%   % * Updated to support click-to-drag of points
%   % * Updated to support cling on legend to exit
%   % * Forces close of the figure upon completion
%
% (new release)
%
% 2026_05_15 by Jaime Rodriguez
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Added inputType optional argument to support multiple drawing modes:
%   %   'path', 'points', and 'patch'.
%   % * Preserved 'path' as the default behavior, where user-selected points
%   %   are displayed as connected line segments.
%   % * Added 'points' mode, where user-selected points are displayed as
%   %   individual markers without connecting line segments.
%   % * Added 'patch' mode, where user-selected points are displayed as a
%   %   closed patch.
%   % * Updated patch display behavior so that, when fewer than 3 valid
%   %   points are available, the selected points are displayed like a path
%   %   instead of an empty patch.
%   % * Added patchCloseMode optional argument to control patch point ordering.
%   % * Added 'ordered' patch close mode, where patch points follow the user
%   %   click order and the last point is connected back to the first point.
%   % * Added 'nearest_free_endpoint' patch close mode, where paths separated
%   %   by [nan nan] rows are ordered by connecting nearest available free
%   %   endpoints.
%   % * Added fcn_INTERNAL_buildPatchPoints helper function to prepare patch
%   %   display points.
%   % * Added fcn_INTERNAL_splitPathByNaNs helper function to split user input
%   %   paths into subpaths separated by [nan nan] rows.
%   % * Added updateDrawing internal function to centralize display updates
%   %   across path, points, and patch modes.
%   % * Added manual axis-limit mode after creating the drawing object to help
%   %   prevent MATLAB from auto-zooming when points are added.
%   % * Added 'c' key command in path mode to visually close separated
%   %   subpaths by connecting nearest available free endpoints without
%   %   modifying the returned pathXY.
%
% 2026_05_19 by Jaime Rodriguez
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Added 'aabb' inputType, where the user selects two opposite corners
%   %   and the function returns the corresponding axis-aligned bounding box.
%   % * Added support for filled patch rendering in normal XY axes using
%   %   separate patch objects underneath the editable user-selected outline.
%   % * Added support for filled patch rendering in GeographicAxes using
%   %   geopolyshape and geoplot.
%   % * Updated patch drawing so that right-click [NaN NaN] separators allow
%   %   the user to create multiple independent patch areas.
%   % * Updated patch drawing so that the editable outline remains visible
%   %   above the filled patch area.
%   % * Updated GeographicAxes support for path, points, patch, and aabb
%   %   drawing modes.
%   % * Updated GeographicAxes panning behavior so map limits are shifted
%   %   consistently using latitude and longitude limits.
%   % * Added updateLineObject helper function to update either normal plot
%   %   objects or geographic plot objects depending on the axes type.
%
% 2026_05_20 by Jaime Rodriguez
% - In script_test_fcn_GetUserInputPath_getUserInputPath
%   % * In the path mode, for example demo 10001, if someone clicks "c",
%   the code incorrectly closes the points by connecting many to the first
%   one. Seems that "c" should just close only the current path, not many
%   paths. Not sure if this is related to patchCloseMode - not sure how
%   this option works. Why is this an option (unclear)?--SOLVED BY DELETING
%   C COMMAND AND PATCHCLOSEMODE
%
%   % * Getting an error "Invalid figure handle" (line 974) when closing
%   figure manually (clicking on "X" and not on the legend patch)--SOLVED
%
%   % * Make sure all sections have assertion tests to avoid warnings (see
%   warnings on Line 442 for example)--SOLVED
%
% - In script_test_fcn_GetUserInputPath_getUserInputPath
%   % * The 'i' input does work
%   % * DeleteD 10008 example
%   % * The aabb mode seems to only allow one AABB to be entered. This is
%   fine and makes sense, see for example test 20005, but seems like we
%   should document this in the header comments--SOLVED
%
% - In fcn_GetUserInputPath_getUserInputPath
%   % * In the path mode, for example demo 10001, if someone clicks "c",
%   the code incorrectly closes the points by connecting many to the first
%   one. Seems that "c" should just close only the current path, not many
%   paths. Not sure if this is related to patchCloseMode - not sure how
%   this option works. Why is this an option (unclear)?--SOLVED BY DELETING
%   C COMMAND AND PATCHCLOSEMODE
%
%   % * Getting an error "Invalid figure handle" (line 974) when closing
%   figure manually (clicking on "X" and not on the legend patch)--SOLVED
%
%   % * Make sure all sections have assertion tests to avoid warnings (see
%   warnings on Line 442 for example)--SOLVED
%
% - In fcn_GetUserInputPath_getUserInputPath
%   % * The 'i' input fixed
%   % * DeleteD 10008 example
%   % * The aabb mode seems to only allow one AABB to be entered. This is
%   fine and makes sense, see for example test 20005, but seems like we
%   should document this in the header comments--SOLVED
%
% (new release)
%
% 2026_05_27 by Jaime Rodriguez
% - In script_test_fcn_GetUserInputPath_getUserInputPath
%   % * Added interactive demo cases for the new 'directedpath' inputType.
%   % * Added a normal XY axes demo for 'directedpath' to verify that
%   %   consecutive user-selected points are connected using direction arrows.
%   % * Added a GeographicAxes demo for 'directedpath' to verify that directed
%   %   paths can be drawn on map-based axes.
%   % * Added interactive demo cases for the new 'onesidedsegment' inputType.
%   % * Added a normal XY axes demo for 'onesidedsegment' to verify that a
%   %   two-point segment is drawn with a perpendicular arrow indicating the
%   %   positive/visible side.
%   % * Added a GeographicAxes demo for 'onesidedsegment' to verify that the
%   %   side indicator can be drawn on map-based axes.
%
% 2026_05_27 by Jaime Rodriguez
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Added 'directedpath' inputType to display user-selected paths with
%   %   direction arrows.
%   % * Added 'onesidedsegment' inputType to display two-point segments with
%   %   a side indicator showing the positive/visible side.
%   % * Added support for both new modes in normal XY axes and GeographicAxes.
%   % * Added helper functions to draw/update arrow objects and keep only the
%   %   two required points in onesidedsegment mode.
%
% 2026_06_08 by Jaime Rodriguez
% - In script_test_fcn_GetUserInputPath_getUserInputPath
%   % * Updated demo coverage after fixing GeographicAxes behavior for the
%   %   new 'directedpath' and 'onesidedsegment' modes.
%   % * Verified that user-selected points can be moved correctly on map-based
%   %   axes without breaking the plotted path.
%   % * Verified that 'onesidedsegment' supports multiple independent segments
%   %   separated by right-click [NaN NaN] rows.
%
% 2026_06_08 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_GetUserInputPath_updateDrawing
%   % * Wrote the code originally 
%   % * Using script_test_fcn_GetUserInputPath_ + getUserInputPath
%   %   % as a starter
% - In fcn_GetUserInputPath_updateDrawing
%   % * Made this function starting with fcn_GetUserInputPath_ +
%   %   % get+UserInputPa
%
% 2026_06_08 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_GetUserInputPath_updateDrawing
%   % * Wrote the code originally 
%   % * Using script_test_fcn_GetUserInputPath_ + getUserInputPath
%   %   % as a starter
% 
% 2026_06_09 by Sean Brennan, sbrennan@psu.edu 
% - In script_test_fcn_GetUserInputPath_updateDrawing
%   % * Fixed bug found in non-empty data and patch input, case 20005
%   % * Changed hLine output type to enable multiple handles and arrays of
%   %   % handles, to cell type. Allows patch, quivers, etc.
%   % * Added all test cases for regular and geoplotting
%
% 2026_06_09 by Sean Brennan, sbrennan@psu.edu
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Added calls to fcn_GetUserInputPath_updateDrawing
%
% 2026_06_09 by Sean Brennan, sbrennan@psu.edu
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Quite a few bug fixes. Geoplot still not working.
%
% 2026_06_10 by Sean Brennan, sbrennan@psu.edu
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Fixed most of the bugs - some bugs still pop up but not repeatable
%
% 2026_06_10 by Sean Brennan, sbrennan@psu.edu
%   % * Fixed bug in fcn_INTERNAL_updateLineObject where the handle wasn't
%   %   % being deleted correctly for the secondary objects.
%   % * Fixed bug in several functions where handle indexing was wrong.
%
% (new release)
%
% 2026_06_27 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_GetUserInputPath_getUserInputPath
%   % * Added Case 10014 to debug zoom in and zoom out bug in geoplotting
%   % * Added Case 10016 to debug passing of plot with prior existing data
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Fixed zoom in and zoom out bug in geoplotting where clicking on the
%   %   % zoom added a point and put the plot in "pan" mode
%   % * Added test to see if plots already exist in the current figure.
%   %   % If so, it does not close the figure but deletes the current plot
%   %   % handles, thus allowing the user to draw on top of existing plo
%
% (new release)
%
% 2026_06_27 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_GetUserInputPath
%   % * Updated installer
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Fixed bug where aabb mode returned the two clicked corners. Now
%   %   % returns the closed box, five points, as the header says.
%   % * Fixed error when the figure already had a legend
%   % * Fixed bug where a figure with an existing plot lost its title
% - In fcn_GetUserInputPath_getUserInputParkingLot
%   % * Finished the function: the user picks and traces the areas of a
%   %   % parking lot, saved by name in one file. Added automatic tests.
% - In fcn_GetUserInputPath_updateDrawing
%   % * Fixed bug where figNum was ignored: now draws in figure figNum
% - In script_test_fcn_GetUserInputPath_getUserInputPath
%   % * Added automatic tests of every input type, with clicks made by a timer
% - In script_test_fcn_GetUserInputPath_updateDrawing
%   % * Added tests of drawing in a figure that is not the current one
% - In README.md
%   % * Corrected the demo name, input types, dependencies and captions
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_demo_GetUserInputPath
%   % * Moved to IVSG template release v1.10 (bootstrap v1.8): the
%   %   % libraries are listed in dependencies.json, and the demos are in
%   %   % DemoScripts, chosen from a menu
%   % * Moved the notes of earlier releases to
%   %   % Documents/Documentation_GetUserInputPath_ReleaseNotes.md
% - In fcn_GetUserInputPath_demoPanels, _demoMenu and _demoIcon
%   % * Copied from the Templates repo, with their test scripts
% - In fcn_GetUserInputPath_getUserInputPath
%   % * No longer calls DebugTools (fcn_DebugTools_breakArrayByNans)
%   % * Fixed bug where a click could land in the wrong place, or be lost,
%   %   % when another figure was the current one
%
% 2026_12_26 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_GetUserInputPath_getUserInputParkingLot
%   % * Added a note to the header: the function will be redesigned
%
% (new release)
```
