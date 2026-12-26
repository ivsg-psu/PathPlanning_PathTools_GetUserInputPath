# GetUserInputPath   (project code GUIPT)
<!-- Kit v0.9 (DRAFT), roles per KIT-D029. Made from Claude_BrennanStarterKit profiles: core, matlab on 2026-12-24. Fill in every <...>; delete sections that don't apply. Keep under ~100 lines: this file loads in every session in this repo. -->

**Owner: Sean Brennan (sbrennan@psu.edu)**   <!-- The repo owner (KIT-D029): reviews and merges into main (in branch mode Claude makes its own claude/ branches, KIT-D053; in owner-commits mode the owner makes them), approves exceptions, deletions and copies between repos. Skills say "the repo owner" and mean this person. -->

**Session marker: 👆 GetUserInputPath**   <!-- One icon per project, from the list in the kit README; no two projects share one (KIT-D022). Every message starts with it, then the time. A second session on this project at the same time adds its role: 👆 GetUserInputPath·UI. -->

**This file and `Documents/Claude/` are this project's rules and record.** Nothing else holds project rules (no copies in a Claude app project, no stray how-we-work files). If another document disagrees with this one, say so to the user.

## Never open   <!-- KIT-D042. Files and folders Claude must never read, search, copy or check, even when asked indirectly. Each line here ALSO gets deny rules in .claude/settings.json, so Claude Code enforces it: "Read(/<path>)", "Edit(/<path>)" and "Bash(*<distinctive part of the name>*)" (a single leading / means "from the repo root"; use /<folder>/** for a whole folder). Never "//C:/...": with the colon it matches nothing (sandbox test 2026-12-07). The Read rule stops Claude's file tools and cat; only the Bash rule stops Windows type and Get-Content; the rule in the global CLAUDE.md covers everything else (scripts, MATLAB, wildcard names). Delete this section only if the repo has no such files. -->
- (none: Sean Brennan, 2026-12-24)

## Git
- GitHub: ivsg-psu/PathPlanning_PathTools_GetUserInputPath
- **Git mode: branch mode**   <!-- "branch mode" (default: Claude commits and pushes only claude/… branches; the repo owner merges into main) or "owner commits" (opt-out: Claude never commits). The two modes differ in .claude/settings.json. To switch modes, the repo owner runs the kit's update_repo_kit.ps1 -GitMode branch (or owner): it changes this line and the settings together, keeping the repo's own rules. Details: skill git-workflow. -->
- File sizes: under 20 MB may be committed; over 20 MB goes to `LargeData/` (never committed) unless the repo owner approves an exception, recorded in `Documents/Claude/style_exceptions.md` (KIT-D030). (GitHub warns at 50 MB and refuses 100 MB.) No `LargeData/` folder yet.

## Purpose
MATLAB tools that collect points a person clicks on a figure, on normal XY axes or on a map (`GeographicAxes`), and return them as an array. Used to trace road boundaries, lane edges, obstacles and map regions by hand. (from README.md:99-101)
The README describes itself as "still in development (alpha testing)". (from README.md, "Major release versions")

## Start here
- State: `Documents/Claude/handoff.md`, `work_queue.md`, `decisions.md` (the kit's start-up hook, installed on each computer, shows Claude the top of the handoff and the open work at session start).
- Paths on this computer (where this repo is, Claude's work folder `Project_GetUserInputPath`, git, MATLAB version): `CLAUDE.local.md`, one per computer, not committed. If it is missing, ask the user and create it from the kit's template.
- Design and reference docs: `Documents/Documentation_GetUserInputPath_<topic>.md`.
- Using the Claude app instead of Claude Code: paste `Documents/Claude/claude_app_project_instructions.md` into the app project's instructions.

## Commands
- Demo menu (needs a person at the screen; also sets up the path and libraries): `script_demo_GetUserInputPath` from the repo root. Template release v1.10, bootstrap v1.8. In a hidden run it is driven by answers in `MATLABFLAG_GETUSERINPUTPATH_DEMO_MENU_RESPONSES`, such as `1|2|q`. (from script_demo_GetUserInputPath.m)
- Full test suite, after the demo's setup part has run: `fcn_DebugTools_testRepoForRelease('_GetUserInputPath_')`; the demo holds this call switched off. (from script_demo_GetUserInputPath.m:156)
- One test: `script_test_fcn_GetUserInputPath_<function>` (six scripts), with `Functions/`, `Data/` and the `Functions/` folder of each library in `Utilities/` on the path. All run hidden, 2 to 100 s each. (run by Claude 2026-12-25)
- Rebuild or batch command: none found.

## Layout (only what differs from the profile's standard)
- `Functions/`: `fcn_GetUserInputPath_getUserInputPath` (the main tool), `..._updateDrawing` (draws the points for each input type), `..._getUserInputParkingLot` (traces the areas of a parking lot into one file; to be redesigned, W012); `..._demoPanels`, `_demoMenu`, `_demoIcon` are copies from the Templates repo: changes go there first, by request. (from Functions/)
- `Functions/DEPRECATED/`: two older functions and their tests, under old names; not for new work. (from Functions/DEPRECATED/)
- `Data/`: the recorded clicks the demos show; tests replay them. (from Data/README_DATA.md)
- `Utilities/`: downloaded libraries, git-ignored, never edited here. (from .gitignore, README.md:142)

## Single sources ("one list in one place")
- Libraries this repo needs: `dependencies.json`, direct ones only.
- Demos in the menu: `demoList`, EDIT HERE block. (from script_demo_GetUserInputPath.m)
- Kinds of area in a parking lot: `fcn_INTERNAL_listAreaNames`, EDIT HERE block; the names are the field names in saved files. (from fcn_GetUserInputPath_getUserInputParkingLot.m)
- Input types (`path`, `points`, `patch`, `aabb`, `directedpath`, `onesidedsegment`): NOT a single source; the `validInputTypes` list is written twice and must be changed in both. (from fcn_GetUserInputPath_getUserInputPath.m:373, fcn_GetUserInputPath_updateDrawing.m:183)
- Three helper functions (split at NaN rows, build the box, keep two points per segment) are also copied in both files. (from fcn_GetUserInputPath_getUserInputPath.m:1315, :1375, :1472; fcn_GetUserInputPath_updateDrawing.m:825, :869, :918)   <!-- Other files point to the list instead of copying it (example: "what never goes to the student repo: README.md, 'What stays in this repo'"). -->

## Conventions for this repo
- Points on a map are `[Latitude Longitude]`, one row per point. (from fcn_GetUserInputPath_getUserInputPath.m:1538)
- Points on normal axes are `[X Y]` as shown on the axes; length units UNCONFIRMED, the code names none and converts nothing.
- A `[NaN NaN]` row separates two paths, patches or segments. (from fcn_GetUserInputPath_getUserInputPath.m:39-40)
- The arrow of a one-sided segment is on the left side going from its first to its second point. (from fcn_GetUserInputPath_getUserInputPath.m:33-34)
- Test figure numbers in `updateDrawing`'s tests: 1xxxx normal axes, 2xxxx map, 3xxxx and 4xxxx the same with an existing plot. (from script_test_fcn_GetUserInputPath_updateDrawing.m:51, :319, :682, :988)

## Related repos
- Change requests to any repo go to the shared folder `%USERPROFILE%\Desktop\Claude\Requests\<that repo>\`, never into that repo (skill `change-requests`, KIT-D052).   <!-- kit line: update_repo_kit.ps1 keeps it current -->
- Errata_Tutorials_DebugTools: the installer, the release check, and needed by PathClass; this repo's own code no longer calls it. (from Installer/, dependencies.json)
- PathPlanning_PathTools_PathClassLibrary: `fcn_Path_snapPointOntoNearestPath` for the insert key. (from fcn_GetUserInputPath_getUserInputPath.m:1065)
- FieldDataCollection_VisualizingFieldData_PlotRoad: `fcn_plotRoad_plotLL` makes the maps in the tests. (from script_test_fcn_GetUserInputPath_updateDrawing.m:329)
- FieldDataCollection_GPSRelatedCodes_GPSClass: installed because PlotRoad needs it. (seen in the install run of 2026-12-25)
- Repos that call this one: HandTrace (`getUserInputPath`, also with `aabb`, and `updateDrawing`), PlotVehicle (`getUserInputPath`); CodeExercises has its own copy of an older function. Private repos were not searched, so tell Sean before a name, input or output changes. (from RepoCensus' receipt for W008, 2026-12-24)

## Glossary
- aabb: axis-aligned bounding box, a rectangle set by two opposite corners. (from fcn_GetUserInputPath_getUserInputPath.m:20-24)
- patch: a filled closed area, drawn once it has 3 points. (from fcn_GetUserInputPath_getUserInputPath.m:14-18)
- one-sided segment: a two-point line with an arrow marking its visible side. (from fcn_GetUserInputPath_getUserInputPath.m:30-35)

## Gotchas
- **Running the demo changes files:** it goes online, deletes library folders in `Utilities/` that are not the latest release, downloads the new ones, and copies the installer over the tracked `Installer/fcn_DebugTools_autoInstallRepos.m`. (from Installer/fcn_DebugTools_autoInstallRepos.m)
- `getUserInputPath` waits for clicks (`uiwait`), so a hidden or batch run hangs; the test script gets around this with a timer that clicks (`fcn_INTERNAL_runWithActions`). (from fcn_GetUserInputPath_getUserInputPath.m:615)
- Never `gca`, `gcf` or a plotting call without axes in this repo's functions: another figure can be the current one, and clicks then land in the wrong place (B005).
- The demo also waits for a key press on any MATLAB other than R2025b, or when the folder path holds a space or a minus sign; not under `matlab -batch`. (from script_demo_GetUserInputPath.m, bootstrap block)
- `getUserInputParkingLot` saves over the file it is given after each traced area; it stops with an error if the file holds other data. (from fcn_GetUserInputPath_getUserInputParkingLot.m, `fcn_INTERNAL_loadBoundaries`)
- `getUserInputPath` closes the figure at the end unless the axes already held a plot. (from fcn_GetUserInputPath_getUserInputPath.m:1173-1176)
- Patches on a map use `geopolyshape`, which needs the Mapping Toolbox. (from fcn_GetUserInputPath_updateDrawing.m:507, fcn_GetUserInputPath_getUserInputPath.m:553)
- The test runner writes no files as read, but opens figures; the DebugTools functions it calls were not read. (from Utilities/DebugTools_v2026_04_18/Functions/fcn_DebugTools_testRepoForRelease.m:445-473)
