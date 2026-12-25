%% Introduction to and Purpose of the Code
% This is the explanation of the code that can be found by running
%
%       script_demo_GetUserInputPath.m
% 
% This is a script to demonstrate the functions within the GetUserInputPath code
% library. This code repo is typically located at:
%
% https://github.com/ivsg-psu/PathPlanning_PathTools_GetUserInputPath
%
% If you have questions or comments, please contact Sean Brennan at
% sbrennan@psu.edu
%
% The purpose of the code is to collect points when the user clicks on the
% screen

% REVISION HISTORY:
% 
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


% TO-DO:
% - 2026_02_12 by Sean Brennan, sbrennan@psu.edu
%   % - Add items here

%% Make sure we are running out of root directory
st = dbstack; 
thisFile = which(st(1).file);
[filepath,name,ext] = fileparts(thisFile);
cd(filepath);

%% START OF STANDARD INSTALLER CODE %%%%%%%%%

%%% Clear paths and folders, if needed
if 1==1
	clear flag_GetUserInputPath_Folders_Initialized
end

if 1==0
	fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
end

if 1==0
	% Resets all paths to factory default
	restoredefaultpath;
end


% Do we need to set up the work space?
if ~exist('flag_GetUserInputPath_Folders_Initialized','var') || 0==flag_GetUserInputPath_Folders_Initialized
	fcn_INTERNAL_setupWorkspace;
	flag_GetUserInputPath_Folders_Initialized = 1;
else
	fprintf(1,'Skipping installs as it appears this was completed previously in this session.\n');
end

%%%% END OF STANDARD INSTALLER CODE %%%%%%%%%



%% Check if repo is ready for release
if 1==0
	figNum = 999999;
	repoShortName = '_GetUserInputPath_';
	fcn_DebugTools_testRepoForRelease(repoShortName, (figNum));
end

%% Start of Demo Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____ _             _            __   _____                          _____          _
%  / ____| |           | |          / _| |  __ \                        / ____|        | |
% | (___ | |_ __ _ _ __| |_    ___ | |_  | |  | | ___ _ __ ___   ___   | |     ___   __| | ___
%  \___ \| __/ _` | '__| __|  / _ \|  _| | |  | |/ _ \ '_ ` _ \ / _ \  | |    / _ \ / _` |/ _ \
%  ____) | || (_| | |  | |_  | (_) | |   | |__| |  __/ | | | | | (_) | | |___| (_) | (_| |  __/
% |_____/ \__\__,_|_|   \__|  \___/|_|   |_____/ \___|_| |_| |_|\___/   \_____\___/ \__,_|\___|
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Start%20of%20Demo%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

disp('Welcome to the demo code for the GetUserInputPath library!')

%% DEMO case: fcn_GetUserInputPath_getUserInputPath
figNum = 10001;
titleString = sprintf('DEMO case: fcn_GetUserInputPath_getUserInputPath ');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

startingXY = [];
pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum));

%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%§

%% function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
% Clear out the variables
clear global flag* FLAG*
clear flag*
clear path

% Clear out any path directories under Utilities
path_dirs = regexp(path,'[;]','split');
utilities_dir = fullfile(pwd,filesep,'Utilities');
for ith_dir = 1:length(path_dirs)
    utility_flag = strfind(path_dirs{ith_dir},utilities_dir);
    if ~isempty(utility_flag)
        rmpath(path_dirs{ith_dir});
    end
end

% Delete the Utilities folder, to be extra clean!
if  exist(utilities_dir,'dir')
    [status,message,message_ID] = rmdir(utilities_dir,'s');
    if 0==status
        error('Unable remove directory: %s \nReason message: %s \nand message_ID: %s\n',utilities_dir, message,message_ID);
    end
end

end % Ends fcn_INTERNAL_clearUtilitiesFromPathAndFolders


%% function fcn_INTERNAL_checkForPriorDebugInstall
function [flag_previousInstallFound, func_handle_addSubdirectoriesToPath, func_handle_autoInstallRepos, func_handle_isThisComputerOnline] = fcn_INTERNAL_checkForPriorDebugInstall

% Initialize default outputs
flag_previousInstallFound = false;
func_handle_addSubdirectoriesToPath = [];
func_handle_autoInstallRepos  = [];
func_handle_isThisComputerOnline  = [];

% Navigate to the Utilities directory
utilitiesFolderSearch = fullfile(pwd,'Utilities');
if exist(utilitiesFolderSearch,'dir')
	dirCommand = fullfile(utilitiesFolderSearch,'DebugTools*.');
	debugsInstalled = dir(dirCommand);

	% Were any DebugTools installs found?
	if ~isempty(debugsInstalled)
		flag_previousInstallFound = true; % Mark flag that it was found
		mostRecentDebugInstall = fullfile(debugsInstalled(end).folder,debugsInstalled(end).name,'Functions');

		currentFolder = pwd; % Save the current folder

		cd(mostRecentDebugInstall); % Move into the utilities folder

		% Create a function handles
		func_handle_addSubdirectoriesToPath = @fcn_DebugTools_addSubdirectoriesToPath;
		func_handle_autoInstallRepos = @fcn_DebugTools_autoInstallRepos;
		func_handle_isThisComputerOnline = @fcn_DebugTools_isThisComputerOnline;

		% Return to the root directory
		cd(currentFolder);
	end
end
end % Ends fcn_INTERNAL_checkForPriorDebugInstall


%% function fcn_INTERNAL_checkForAutoinstall
function [flag_previousInstallFound, func_handle_autoInstallRepos] = fcn_INTERNAL_checkForAutoinstall

flag_previousInstallFound = false;

% Navigate to the Utilities directory
autoinstallFolderSearch = fullfile(pwd,'Installer');
if exist(autoinstallFolderSearch,'dir')
	flag_previousInstallFound = true;% Set flag to indicate it was found
	currentFolder = pwd; % Save the current folder
	cd(autoinstallFolderSearch); % Move into the Installer folder
	func_handle_autoInstallRepos = @fcn_DebugTools_autoInstallRepos; % Create function handle
	cd(currentFolder); % Return to the root directory
end
end % fcn_INTERNAL_checkForAutoinstall


%% fcn_INTERNAL_setupWorkspace
function fcn_INTERNAL_setupWorkspace 

thisRepoString = 'GetUserInputPath';


%%%%
% Install dependencies
% Define a universal resource locator (URL) pointing to the repos of
% dependencies to install. Note that DebugTools is always installed
% automatically, first, even if not listed:
ith_repo = 0;

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary';
dependencySubfolders{ith_repo} = {'Functions','Data'};
dependencyInstallRootName{ith_repo} = 'PathClass';
dependencySubdependencyRootNames{ith_repo} = {'DebugTools','GPSClass'}'; 

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/FieldDataCollection_VisualizingFieldData_PlotRoad';
dependencySubfolders{ith_repo} = {'Functions','Data'};
dependencyInstallRootName{ith_repo} = 'PlotRoad';
dependencySubdependencyRootNames{ith_repo} = {'DebugTools','GPSClass','BreakDataIntoLaps','PathClass'}'; 

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/FieldDataCollection_GPSRelatedCodes_GPSClass';
dependencySubfolders{ith_repo} = {'Functions'};
dependencyInstallRootName{ith_repo} = 'GPSClass';
dependencySubdependencyRootNames{ith_repo} = {'DebugTools'}; 

ith_repo = ith_repo+1;
dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/FeatureExtraction_DataClean_BreakDataIntoLaps';
dependencySubfolders{ith_repo} = {'Functions','Data'};
dependencyInstallRootName{ith_repo} = 'BreakDataIntoLaps';
dependencySubdependencyRootNames{ith_repo} = {'DebugTools','GPSClass'}';


% Collect all the dependencies together in one list
directDependencies = {};
indirectDependencies = {};

for jth_repo = 1:length(dependencyURLs)
	directDependencies = unique([directDependencies; dependencyInstallRootName{jth_repo}], 'stable');
	indirectDependencies = unique([indirectDependencies; dependencySubdependencyRootNames{jth_repo}], 'stable');
end
indirectDependencies = unique([indirectDependencies;directDependencies]);

fprintf(1,'This %s repo has the following direct dependencies:\n',thisRepoString)
fprintf('\t%s\n', directDependencies{:});
fprintf(1,'This %s repo has the following indirect dependencies:\n', thisRepoString)
fprintf('\t%s\n', indirectDependencies{:});

% ith_repo = ith_repo+1;
% dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/FieldDataCollection_VisualizingFieldData_PlotRoad';
% dependencySubfolders{ith_repo} = {'Functions','Data'};

% ith_repo = ith_repo+1;
% dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/PathPlanning_GeomTools_GeomClassLibrary';
% dependencySubfolders{ith_repo} = {'Functions','Data'};

% ith_repo = ith_repo+1;
% dependencyURLs{ith_repo} = 'https://github.com/ivsg-psu/PathPlanning_MapTools_MapGenClassLibrary';
% dependencySubfolders{ith_repo} = {'Functions','testFixtures','GridMapGen'};




% Check if prior installs exist
[flag_previousDebugFound, func_handle_addSubdirectoriesToPath, func_handle_autoInstallReposDebug, func_handle_isThisComputerOnline] = fcn_INTERNAL_checkForPriorDebugInstall;
[flag_previousAutoinstallFound, func_handle_autoInstallReposAutoinstall] = fcn_INTERNAL_checkForAutoinstall;

if ~flag_previousDebugFound && ~flag_previousAutoinstallFound
	error('Installers are missing. Irrecoverable error!');
else
	% Decide which autoInstaller to use, defaulting to the most recent
	% one
	if flag_previousDebugFound
		func_handle_autoInstallRepos = func_handle_autoInstallReposDebug;
	else
		func_handle_autoInstallRepos = func_handle_autoInstallReposAutoinstall;
	end
end

% Check if online?
if flag_previousDebugFound
	flag_isOnline = func_handle_isThisComputerOnline();
else
	flag_isOnline = true; % Default to assuming online
end

% If computer is onffline, install folders manually
if ~flag_isOnline
	fprintf(1,'This computer appears to be offline. The code will be run with libraries that are already installed. However, any updates to these libraries including bug fixes may be missed. Use code with caution!\n');
	fprintf(1,'Press any key to continue.\n');
	% pause;

	if ~flag_previousDebugFound
		error('Computer appears offline and no prior installs found of debug folders. A prior install of this folder is needed to proceed. Quitting.');
	end
	pathToSearch = fullfile(pwd,'Utilities');
	subfolders = dir(pathToSearch);
	subfolders = subfolders([subfolders.isdir]);
	namedSubfolders = subfolders(~ismember({subfolders.name},{'.','..'}));
	existingFolderNameList = {namedSubfolders.name}';

	dependencyInstallRootName = [{'DebugTools'},dependencyInstallRootName(:)']';
	dependencySubfolders      = [{{'Functions','Data'}},dependencySubfolders(:)']';
	% Add each locally available dependency to the MATLAB path
	for ith_repo = 1:length(dependencyInstallRootName)
		thisRootName = dependencyInstallRootName{ith_repo};

		if ~contains(existingFolderNameList,thisRootName)
			error('A required dependency, named %.s, was not found among the packages already installed in the Utilities folder. A prior install of this folder is needed to proceed. Quitting.',thisRootName);
		else
			folderIndexToAdd = find(contains(existingFolderNameList,thisRootName),1);
		end

		fprintf(1,'\tAdding already installed library to the path: %s\n',namedSubfolders(folderIndexToAdd).name);
		thisFolderRoot = fullfile(namedSubfolders(folderIndexToAdd).folder,namedSubfolders(folderIndexToAdd).name);
		func_handle_addSubdirectoriesToPath(thisFolderRoot,dependencySubfolders{ith_repo});
	end

else
	% Clear prior global variable flags
	clear global FLAG_*

	% Call the function to do the install
	func_handle_autoInstallRepos(dependencyURLs, dependencySubfolders, (0), (-1));
end

% Add this function's folders to the path
this_project_folders = {...
	'Functions','Data'};
fprintf(1,'\tAdding this project folders to the path: \n');
for ith_folder = 1:length(this_project_folders)
	thisFolder = this_project_folders{ith_folder};
	fprintf(1,'\t\tAdding subfolder: %s\n',thisFolder);
end
fcn_DebugTools_addSubdirectoriesToPath(pwd,this_project_folders)


%%%%
%  Set environment flags for input checking in GetUserInputPath library
% These are values to set if we want to check inputs or do debugging
setenv('MATLABFLAG_GETUSERINPUTPATH_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_GETUSERINPUTPATH_FLAG_DO_DEBUG','0');

%%%%
%  Set environment flags that define the ENU origin
% This sets the "center" of the ENU coordinate system for all plotting
% functions
% Location for Test Track base station
setenv('MATLABFLAG_PLOTROAD_REFERENCE_LATITUDE','40.86368573');
setenv('MATLABFLAG_PLOTROAD_REFERENCE_LONGITUDE','-77.83592832');
setenv('MATLABFLAG_PLOTROAD_REFERENCE_ALTITUDE','344.189');


%%%%
%  Set environment flags for plotting
% These are values to set if we are forcing image alignment via Lat and Lon
% shifting, when doing geoplot. This is added because the geoplot images
% are very, very slightly off at the test track, which is confusing when
% plotting data
setenv('MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LAT','-0.0000008');
setenv('MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LON','0.0000054');



%%%%
%  Set up warnings
thisVersion = version('-release');
thisVersionYear = str2double(thisVersion(1:4));

% Confirm that this is 2025b
if ~strcmpi(thisVersion,'2025b')

	% Save current backtrace state, turn it off, issue the warning, then restore
	saved = warning("query","backtrace");
	warning("off","backtrace");
	if thisVersionYear<2025
		warning('Expected release versions 2025a or 2025b, but found older release %s instead.',thisVersion);
		fcn_DebugTools_cprintf('*red','Many errors may be introduced by using an older MATLAB version.\n Students using out-of-date versions are far more likely to face additional challenges in completing assignments.\n');
    elseif thisVersionYear>2025
		warning('Expected release versions 2025a or 2025b, but found newer release %s instead.',thisVersion);
		fcn_DebugTools_cprintf('*red','Newer versions have not been tested yet but should work.\nStudents are asked to report any code discrepancies so that the code can remain up-to-date!.\n');
	end
	warning(saved);
	fprintf(1,'Press any key to continue.\n');
	pause;
end

thisPath = pwd;

% Confirm that path contains no spaces
if contains(thisPath,' ')
	warning('A space character was found in the working path: %s. Spaces in file names and paths can cause evaluation errors in some of the functions within this code set.',thisPath);
	fcn_DebugTools_cprintf('*red','Please consider installing the code into a folder that has no spaces.');
	fprintf(1,'Press any key to continue.\n');
	pause;
end

% Confirm that path contains no minus signs
if contains(thisPath,'-')
	warning('A minus character was found in the working path: %s. Minus signs in file names and paths will cause evaluation errors in some of the functions within this code set.',thisPath);
	fcn_DebugTools_cprintf('*red','Please re-install the code into a folder that has no minus signs in the path name.');
	fprintf(1,'Press any key to continue.\n');
	pause;
end


% %% Create Submissions folder
% if ~exist(fullfile(pwd,'Submissions'),'dir')
% 	mkdir('Submissions');
% end
% 
% %% Create StudentWork folder
% if ~exist(fullfile(pwd,'StudentWork'),'dir')
% 	mkdir('StudentWork');
% end

end % Ends fcn_INTERNAL_setupWorkspace