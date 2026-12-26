# PathPlanning_PathTools_GetUserInputPath

<!--
The following template is based on:
Best-README-Template
Search for this, and you will find!
>
<!-- PROJECT LOGO -->
<br />
<p align="center">
  <!-- <a href="https://github.com/ivsg-psu/FeatureExtraction_Association_PointToPointAssociation">
    <img src="images/logo.png" alt="Logo" width="80" height="80">
  </a> -->

  <h2 align="center"> PathPlanning_PathTools_GetUserInputPath
  </h2>

  <pre align="center">
    <img src=".\Images\fcn_GetUserInputPath_getUserInputPath_Reber.png" alt="main getuserinput picture" width="832" height="505">
    <!--figcaption>Fig.1 - The typical progression of map generation.</figcaption -->
    <font size="-2">Photo by <a href="https://unsplash.com/@alicekat?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Alice Donovan Rouse</a> on <a href="https://unsplash.com/photos/sand-pathway-surrounding-grass-pZ61ZA8QgcY?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a>
    </font>
</pre>

  <p align="center">
    The purpose of this code is to collect user points as they click on a figure.
    <br />
    <!-- a href="https://github.com/ivsg-psu/FeatureExtraction_Association_PointToPointAssociation"><strong>Explore the docs »</strong></a>
    <br />
    <br />
    <a href="https://github.com/ivsg-psu/PathPlanning_PathTools_GetUserInputPath/blob/main/script_demo_GetUserInputPath.m">View Demo</a>
    <a href="https://github.com/ivsg-psu/PathPlanning_PathTools_GetUserInputPath/issues">Report Bug</a>
    <a href="https://github.com/ivsg-psu/PathPlanning_PathTools_GetUserInputPath/issues">Request Feature</a>
  </p>
</p>

***

<!-- TABLE OF CONTENTS -->
<details open="open">
  <summary><h2 style="display: inline-block">Table of Contents</h2></summary>
  <ol>
    <li>
      <a href="#about-the-project">About the Project</a>
    </li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#installation">Installation</a></li>
      </ul>
    </li>
    <li>
      <a href="#directories">Repo Structure</a>
      <ul>
        <li><a href="#directories">Top-Level Directories</a></li>
        <li><a href="#dependencies">Dependencies</a></li>
      </ul>
    </li>
    <li>
      <a href="#functions">Functions</a>
      <ul>
        <li><a href="#basic-support-functions">Basic Support Functions</a></li>
        <li><a href="#core-functions">Core Functions</a></li>
        <li><a href="#fcn_getuserinputpath_getuserinputpath">fcn_GetUserInputPath_getUserInputPath</a></li>
        <li><a href="#fcn_getuserinputpath_getuserinputparkinglot">fcn_GetUserInputPath_getUserInputParkingLot</a></li>
      </ul>
    </li>
    <li>
      <a href="#usage">Usage</a>
      <ul>
        <li><a href="#general-usage">General Usage</a></li>
        <li><a href="#examples">Examples</a></li>
      </ul>
    </li>
    <li>
      <a href="#geographicaxes-usage">GeographicAxes Usage</a>
    </li>
    <li>
      <a href="#interactive-controls">Interactive Controls</a>
    </li>
    <li>
      <a href="#license">License</a>
    </li>
    <li>
      <a href="#major-release-versions">Major Release Versions</a>
    </li>
    <li>
      <a href="#contact">Contact</a>
    </li>
  </ol>
</details>
***

<!-- ABOUT THE PROJECT -->
## About The Project

<!--[![Product Name Screen Shot][product-screenshot]](https://example.com)-->

This repository contains MATLAB tools for interactively collecting user-defined geometric data from figures. The core function, `fcn_GetUserInputPath_getUserInputPath`, lets users click directly on a plot or map to create paths, point sets, filled patches, or axis-aligned bounding boxes.

The tool supports standard XY axes as well as MATLAB `GeographicAxes`, making it suitable for both regular plots and map-based workflows. It can be used to manually trace road boundaries, lane edges, obstacles, map regions, or other spatial features and return the selected data as structured MATLAB coordinate arrays.

Supported drawing modes are `path`, `points`, `patch`, `aabb`, `directedpath`, and `onesidedsegment`. The function also supports right-click `[NaN NaN]` separators for splitting paths or creating independent patch areas, as well as point insertion, deletion, dragging, and view panning during interactive input.

<a href="#pathplanning_pathtools_getuserinputpath">Back to top</a>

***

<!-- GETTING STARTED -->
## Getting Started

To get a local copy up and running follow these simple steps.

### Installation

1. Make sure to run MATLAB 2025b, the release this code is tested with. On any other release, the demo script pauses until a key is pressed, and before 2025 it also warns that errors are likely. Filled patches on a map (`GeographicAxes`) also need the Mapping Toolbox.

2. Clone the repo

   ```sh
   git clone https://github.com/ivsg-psu/pathplanning_pathtools_getuserinputpath
   ```

3. Run the main code in the root of the folder (script_demo_GetUserInputPath.m), this will download the required utilities for this code, unzip the zip files into a Utilities folder (.\Utilities), and update the MATLAB path to include the Utility locations. Later runs download a utility again only when it has a newer release, and remove the older copy. Note: to force the install to occur again, delete the Utilities directory and clear all global variables in MATLAB (type: "clear global *").
4. Confirm it works! Run script_demo_GetUserInputPath. If the code works, a menu of demos opens in its own window. Click a demo (or type its number) to watch it play, step by step. Demo 4 opens a figure where you can click a path of your own; press `Return` to finish. Close the menu with its cross button or `q`.

<a href="#pathplanning_pathtools_getuserinputpath">Back to top</a>

***

<!-- STRUCTURE OF THE REPO -->
### Directories

The following are the top level directories within the repository:
<ul>
 <li>/Data folder: The recorded clicks that the demos show, described in README_DATA.md.</li>
 <li>/DemoScripts folder: Demo scripts that show the functions at work, step by step. The menu of script_demo_GetUserInputPath.m runs them. Each has an explanation file, Documents/Documentation_GetUserInputPath_DemoExplanation_&lt;topic&gt;.md.</li>
 <li>/Documents folder: Descriptions of the functionality and usage of the various MATLAB functions and scripts in the repository.</li>
 <li>/Functions folder: The majority of the code for collecting and drawing user-selected points is implemented in this directory. All functions as well as test scripts are provided.</li>
 <li>/Images folder: The images used by this README and by the files in /Documents.</li>
 <li>/Installer folder: The installer function that the demo script uses to download the dependencies, a copy from DebugTools.</li>
 <li>/Utilities folder: Dependencies that are utilized but not implemented in this repository are placed in the Utilities directory. These can be single files but are most often folders containing other cloned repositories.</li>
</ul>

<a href="#pathplanning_pathtools_getuserinputpath">Back to top</a>

***

### Dependencies

The libraries that this repo calls directly, PathClassLibrary and PlotRoad, are listed in the file dependencies.json at the repo root. The installer installs these, the libraries they list themselves, and DebugTools.

* [Errata_Tutorials_DebugTools](https://github.com/ivsg-psu/Errata_Tutorials_DebugTools) - The DebugTools repo is used for the automated folder setup, and by the other libraries. The functions in this repo do not call it directly. The repo can be found at: <https://github.com/ivsg-psu/Errata_Tutorials_DebugTools>

* [PathPlanning_PathTools_PathClassLibrary](https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary) - the PathClassLibrary contains the tool used to find the segment of the path that is closest to the mouse, when a point is inserted with the `i` key. The repo can be found at: <https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary>

* [FieldDataCollection_VisualizingFieldData_PlotRoad](https://github.com/ivsg-psu/FieldDataCollection_VisualizingFieldData_PlotRoad) - the PlotRoad library makes the maps used in the GeographicAxes examples and tests. The repo can be found at: <https://github.com/ivsg-psu/FieldDataCollection_VisualizingFieldData_PlotRoad>

* [FieldDataCollection_GPSRelatedCodes_GPSClass](https://github.com/ivsg-psu/FieldDataCollection_GPSRelatedCodes_GPSClass) - this is installed because PlotRoad needs it. The functions in this repo do not call it directly.

    The demo script installs each of these in a folder called "Utilities" under the root folder, with the release in the folder name, for example ./Utilities/DebugTools_2026_12_24/ . They are downloaded from GitHub, so the first run needs an internet connection.

<a href="#pathplanning_pathtools_getuserinputpath">Back to top</a>

***

<!-- FUNCTION DEFINITIONS -->
## Functions

### Basic Support Functions

`fcn_GetUserInputPath_updateDrawing` draws the selected points for each input type. `fcn_GetUserInputPath_demoPanels`, `fcn_GetUserInputPath_demoMenu` and `fcn_GetUserInputPath_demoIcon` play the demos and show their menu; they are copies from the IVSG template.

***

### Core Functions

#### fcn_GetUserInputPath_getUserInputPath

`fcn_GetUserInputPath_getUserInputPath` is the core function of this repository. It provides an interactive MATLAB interface for collecting user-defined geometry directly from a figure. The user clicks on a standard XY plot or on a MATLAB `GeographicAxes` map, and the function returns the selected coordinates as a MATLAB array.

The function supports six drawing modes:

- `path`: collects connected line segments from user-selected points.
- `points`: collects discrete points without connecting them.
- `patch`: creates filled polygonal areas from user-selected points.
- `aabb`: creates one axis-aligned bounding box from two opposite corners.
- `directedpath`: collects a path that is drawn with arrows from each point to the next.
- `onesidedsegment`: collects two-point segments, each drawn with an arrow showing its positive (visible) side.

Right-clicking inserts a `[NaN NaN]` row, which separates independent path or patch sections. This allows the user to define multiple disconnected paths or multiple independent patch areas within a single function call.

The function also supports basic interactive editing:

- `-`: removes the most recent point.
- `d`: deletes the closest selected point.
- `i`: inserts a new point into the nearest existing segment.
- Click-drag: moves an existing point or pans the current view.
- `Return`: finishes the user input and returns the selected data.

For `aabb` mode, the function is intended to define one bounding box per function call. The user selects two opposite corners, and the function returns a closed five-point rectangle. If additional points are selected, the second corner is updated rather than creating multiple boxes.

The function can also start from an existing `startingXY` array, allowing previous user input to be loaded, displayed, edited, and returned again.

<pre align="center">
  <img src=".\Images\fcn_GetUserInputPath_getUserInputPath.png" alt="fcn_GetUserInputPath_getUserInputPath picture" width="400" height="300">
  <figcaption>Fig - The function fcn_GetUserInputPath_getUserInputPath collects interactive user-defined geometry from standard XY axes and GeographicAxes.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_GetUserInputPath_getUserInputParkingLot

`fcn_GetUserInputPath_getUserInputParkingLot` records the areas of a parking lot in one file. It shows a list of the kinds of area, such as the outer boundary, a crosswalk, or a speed bump. The user picks a kind, traces it in the figure with the controls of `fcn_GetUserInputPath_getUserInputPath`, and picks the next one, until pressing "Finish".

**This function is going to be redesigned.** How it is called, and the file it saves, may change, so please do not build on it yet.

```
pathXY = fcn_GetUserInputPath_getUserInputParkingLot(fileNameLaneBoundaries, figNum);
```

The file is a MAT-file with one structure, `parkingLotBoundaries`, with one field per traced area, for example `parkingLotBoundaries.parkingLotOuterBoundaries`. It is saved after each area. If the file exists already, its areas are shown and can be edited. The output `pathXY` holds the points of all areas, with a `[NaN NaN]` row between areas.

<a href="#pathplanning_pathtools_getuserinputpath">Back to top</a>

***

<!-- USAGE EXAMPLES -->
## Usage
<!-- Use this space to show useful examples of how a project can be used.
Additional screenshots, code examples and demos work well in this space. You may
also link to more resources. -->
The main workflow is based on calling `fcn_GetUserInputPath_getUserInputPath` from an existing MATLAB figure. The figure can use either standard XY axes or MATLAB `GeographicAxes`.

The function waits for the user to interactively select points and returns the selected coordinates when the `Return` key is pressed.


### General Usage

```
pathXY = fcn_GetUserInputPath_getUserInputPath(startingXY, figNum, inputType);
````
Where:
- startingXY is an optional Nx2 array of existing points to load and edit.
- figNum is the MATLAB figure number where the user input should be collected.
- inputType defines the drawing mode.
Supported values for `inputType`:

     * 'path'
     * 'points'
     * 'patch'
     * 'aabb'
     * 'directedpath'
     * 'onesidedsegment'

***

### Examples

1. Path mode

Use path mode to collect connected line segments.

Left-click adds points to the path. Right-click inserts a [NaN NaN] separator, allowing the user to start a new disconnected path section.

<pre align="center">
  <img src=".\Images\path_mode.png" alt="fcn_GetUserInputPath_getUserInputPath picture" width="428" height="270"
  4">
  <figcaption>Fig - Example of path mode, where user-selected points are connected as continuous line segments. </figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

2. Points mode

Use points mode to collect discrete points without connecting them.

<pre align="center">
  <img src=".\Images\points_mode.png" alt="fcn_GetUserInputPath_getUserInputPath picture" width="441" height="305"
  4">
  <figcaption>Fig - Example of points mode, where user-selected locations are displayed as individual discrete points without connecting lines.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

3. Patch mode

Use patch mode to define filled polygonal areas.

<pre align="center">
  <img src=".\Images\patch_mode.png" alt="fcn_GetUserInputPath_getUserInputPath picture" width="440" height="301"
  4">
  <figcaption>Fig - Example of patch mode, where user-selected points define a filled polygonal area.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

When at least three valid points are available, the selected points define a filled patch. Right-click inserts a [NaN NaN] separator, allowing multiple independent patch areas to be defined in the same call.

4. AABB mode

Use aabb mode to define one axis-aligned bounding box from two opposite corners.

<pre align="center">
  <img src=".\Images\aabb_mode.png" alt="fcn_GetUserInputPath_getUserInputPath picture" width="440" height="301"
  4">
  <figcaption>Fig - Example of aabb mode, where two opposite corners define an axis-aligned bounding box.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

The returned result is a closed rectangle with five points: the four corners, then the first corner again. This mode is intended to define one AABB per function call. If additional points are selected, the second corner is updated rather than creating additional boxes.

5. Directed path mode

Use directedpath mode to collect a path whose direction matters. An arrow is drawn from each point to the next. Right-click inserts a [NaN NaN] separator, as in path mode.

6. One-sided segment mode

Use onesidedsegment mode to collect segments of two points each. A small arrow shows the positive (visible) side, which is the left side when moving from the first point to the second. A third click moves the second point; right-click inserts a [NaN NaN] separator, to start another segment.

<a href="#pathplanning_pathtools_getuserinputpath">Back to top</a>

<!-- GeographicAxes -->
## GeographicAxes Usage

The same function can be used on MATLAB GeographicAxes.
```
figNum = 5;
figure(figNum); clf;

fcn_plotRoad_plotLL([], [], figNum);
set(gca, 'MapCenter', [40.793695059681355 -77.864213807810174], 'ZoomLevel', 20);

pathXY = fcn_GetUserInputPath_getUserInputPath([], figNum, 'path');
```

This allows users to collect points in any of the drawing modes directly from map-based views. On a map, each returned row is [Latitude Longitude].

<pre align="center">
  <img src=".\Images\GeographicAxes.png" alt="fcn_GetUserInputPath_getUserInputPath picture" width="471" height="313"
  4">
  <figcaption>Fig - Example of Geographic Axes map. </figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>


<!-- INTERACTIVE CONTROLS -->
## Interactive Controls
During interaction, the following controls are available:

| Action                      | Behavior                                          |
| --------------------------- | ------------------------------------------------- |
| Left-click                  | Adds a point                                      |
| Right-click                 | Inserts a `[NaN NaN]` separator                   |
| Click-drag on a point       | Moves the selected point                          |
| Click-drag away from points | Pans the current view                             |
| `-`                         | Removes the most recent point                     |
| `d`                         | Deletes the closest point                         |
| `i`                         | Inserts a point into the nearest existing segment |
| `Return`                    | Finishes input and returns the selected data      |
| Click "Click Here To Exit" in the legend | Same as `Return`                     |


<!-- LICENSE -->
## License

Distributed under the MIT License. See `LICENSE` for more information.

<a href="#pathplanning_pathtools_getuserinputpath">Back to top</a>

***

## Major release versions

This code is still in development (alpha testing)

The notes of each release are in [Documents/Documentation_GetUserInputPath_ReleaseNotes.md](Documents/Documentation_GetUserInputPath_ReleaseNotes.md).

<a href="#pathplanning_pathtools_getuserinputpath">Back to top</a>

***

<!-- CONTACT -->
## Contact

Sean Brennan - [sbrennan@psu.edu](sbrennan@psu.edu)

Project Link: [https://github.com/ivsg-psu/pathplanning_pathtools_getuserinputpath](https://github.com/ivsg-psu/pathplanning_pathtools_getuserinputpath)

<a href="#pathplanning_pathtools_getuserinputpath">Back to top</a>

***

<!-- MARKDOWN LINKS & IMAGES -->
<!-- https://www.markdownguide.org/basic-syntax/#reference-style-links -->
