function pathXY = fcn_GetUserInputPath_getUserInputParkingLot(fileNameLaneBoundaries, varargin)
% fcn_GetUserInputPath_getUserInputParkingLot
% A function for the user to trace the areas of a parking lot by clicking on
% a figure, and to save them in one file.
%
% The function shows a list of the kinds of area, for example the outer
% boundary, a crosswalk or a speed bump. The user picks a kind and traces it
% in the figure, then picks the next one, until pressing "Finish". The file is
% saved after each traced area. Picking a kind that has points already opens
% it for editing.
%
% While tracing, the keys and clicks are those of
% fcn_GetUserInputPath_getUserInputPath: click to add a point, right-click to
% insert a [nan nan] row, which makes a gap, for example between two
% crosswalks; the "minus" or hyphen key removes the most recent point; the
% "return" key ends the tracing of this area.
%
% NOTE: this function is going to be redesigned, because it is difficult to
% use. How it is called, and the file it saves, may change.
%
% FORMAT:
%
%      pathXY = fcn_GetUserInputPath_getUserInputParkingLot(fileNameLaneBoundaries, (figNum))
%
% INPUTS:
%
%      fileNameLaneBoundaries: a string or char array containing the name of
%      the MAT-file with all boundary information. If the file exists, its
%      areas are shown and can be edited; if not, it is made when the first
%      area is traced. The file holds one structure, parkingLotBoundaries,
%      with one field per traced area. Each field is an Nx2 matrix of points
%      with the name of the kind of area, for example
%      parkingLotBoundaries.parkingLotOuterBoundaries.
%
%      (OPTIONAL INPUTS)
%
%      figNum - the number of the figure to click in, for example one with a
%      map or a picture of the parking lot. If empty or not given, a new
%      figure is made. A figure is always needed: if set to -1, input checking
%      and debugging are skipped, and a new figure is made.
%
% OUTPUTS:
%      pathXY: matrix (Nx2) with the points of all areas in the file, in the
%      order of the list, with a [nan nan] row between areas. The columns are
%      X and Y, or latitude and longitude on a map. If there are no points,
%      this is [nan nan].
%
% DEPENDENCIES:
%
%      fcn_GetUserInputPath_getUserInputPath
%
% EXAMPLES:
%
%      % BASIC example
%      fileName = fullfile(pwd,'Data','myParkingLot.mat');
%      pathXY = fcn_GetUserInputPath_getUserInputParkingLot(fileName)
%
% See the script: script_test_fcn_GetUserInputPath_getUserInputParkingLot
% for a full test suite.
%
% This function was written on 2020_10_15 by S. Brennan
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% As: fcn_pathtools_getUserInputPath
%
% 2020_10_15 - wrote the code
%
% As: fcn_GetUserInputPath_getUserInputPath
%
% 2026_02_12 by Sean Brennan, sbrennan@psu.edu
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Renamed function to library standard
%   % * Modified to allow real-time plotting
%
% 2026_02_13 by Sean Brennan, sbrennan@psu.edu
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Updated to support panning with mouse without interrupting point
%   %   capture
%
% As fcn_GetUserInputPath_getUserInputParkingLot
%
% 2026_02_26 by Sean Brennan, sbrennan@psu.edu
% - In fcn_GetUserInputPath_getUserInputParkingLot
%   % * Created file from fcn_GetUserInputPath_getUserInputPath
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_GetUserInputPath_getUserInputParkingLot
%   % * Finished the function: the user picks a kind of area from a list,
%   %   % traces it, and picks the next. One file holds all areas by name.
%   % * Clicking is now done by fcn_GetUserInputPath_getUserInputPath
%   % * Corrected the name asphaltSurfaceBoundaries, and removed the second
%   %   % copy of raisedEntryExitKiosk_physical from the list
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_GetUserInputPath_getUserInputParkingLot
%   % * Uses the axes of figure figNum, never gca
%
% 2026_12_26 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_GetUserInputPath_getUserInputParkingLot
%   % * Added a note to the header: the function will be redesigned


% TO-DO:
% - 2026_12_26 by Sean Brennan, sbrennan@psu.edu
%   % - Redesign: difficult to use, and a big departure from the previous
%   %   % concept


%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the figNum variable input
% argument (varargin) is given a number of -1, which is not a valid figure
% number.
MAX_NARGIN = 2; % The largest Number of argument inputs to the function
flag_max_speed = 0; % The default. This runs code with all error checking
if (nargin==MAX_NARGIN && isequal(varargin{end},-1))
	flag_do_debug = 0; % Flag to plot the results for debugging
	flag_check_inputs = 0; % Flag to perform input checking
	flag_max_speed = 1;
else
	% Check to see if we are externally setting debug mode to be "on"
	flag_do_debug = 0; % Flag to plot the results for debugging
	flag_check_inputs = 1; % Flag to perform input checking
	MATLABFLAG_GETUSERINPUTPATH_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_GETUSERINPUTPATH_FLAG_CHECK_INPUTS");
	MATLABFLAG_GETUSERINPUTPATH_FLAG_DO_DEBUG = getenv("MATLABFLAG_GETUSERINPUTPATH_FLAG_DO_DEBUG");
	if ~isempty(MATLABFLAG_GETUSERINPUTPATH_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_GETUSERINPUTPATH_FLAG_DO_DEBUG)
		flag_do_debug = str2double(MATLABFLAG_GETUSERINPUTPATH_FLAG_DO_DEBUG);
		flag_check_inputs  = str2double(MATLABFLAG_GETUSERINPUTPATH_FLAG_CHECK_INPUTS);
	end
end

% flag_do_debug = 1;

if flag_do_debug % If debugging is on, print on entry/exit to the function
	st = dbstack; %#ok<*UNRCH>
	fprintf(1,'STARTING function: %s, in file: %s\n',st(1).name,st(1).file);
	debug_figNum = 999978; %#ok<NASGU>
else
	debug_figNum = []; %#ok<NASGU>
end

%% check input arguments?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____                   _
%  |_   _|                 | |
%    | |  _ __  _ __  _   _| |_ ___
%    | | | '_ \| '_ \| | | | __/ __|
%   _| |_| | | | |_) | |_| | |_\__ \
%  |_____|_| |_| .__/ \__,_|\__|___/
%              | |
%              |_|
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if 0==flag_max_speed
	if flag_check_inputs
		% Are there the right number of inputs?
		narginchk(1,MAX_NARGIN);

		% Is the file name a piece of text?
		if ~(ischar(fileNameLaneBoundaries) && size(fileNameLaneBoundaries,1)==1) && ...
				~(isstring(fileNameLaneBoundaries) && isscalar(fileNameLaneBoundaries))
			error('GetUserInputPath:fileNameNotText', ...
				'The first input must be the name of the file to save in, as a string or char array.');
		end
	end
end

% The same file name is used to look for the file and to save it. MATLAB adds
% .mat when saving, so add it here if there is no extension.
fileName = char(fileNameLaneBoundaries);
[folderName, ~, extension] = fileparts(fileName);
if isempty(extension)
	fileName = cat(2,fileName,'.mat');
end

% Check the folder now, not after the user has done all the tracing
if ~isempty(folderName) && ~isfolder(folderName)
	error('GetUserInputPath:folderNotFound', ...
		'The folder to save in does not exist: %s',folderName);
end

% Does user want to show the plots?
flag_do_plots = 1; % Default is to show plots
figNum = [];
if (0==flag_max_speed) && (MAX_NARGIN == nargin)
	temp = varargin{end};
	if ~isempty(temp) % Did the user NOT give an empty figure number?
		figNum = temp;
		flag_do_plots = 1;
	end
end

%% Main code starts here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Load the areas that were traced before, if any
parkingLotBoundaries = fcn_INTERNAL_loadBoundaries(fileName);

% The names to pick from. Names in the file that are not in the list are kept,
% and added at the end.
areaNames = fcn_INTERNAL_listAreaNames;
areaNames = unique([areaNames; fieldnames(parkingLotBoundaries)],'stable');

% Prep figure
if isempty(figNum)
	temp = figure;
	figNum = get(temp,'Number');
end
h_fig = figure(figNum);
ax = get(h_fig,'CurrentAxes');
if isempty(ax)
	ax = axes('Parent',h_fig);
end
hold(ax,'on');
nameOfFigure = h_fig.Name;

% Show the areas in the file. The first line is empty: it tells the tracing
% function that the figure is in use, so that it does not close it.
fcn_INTERNAL_plotArea(ax, [nan nan], 'no area');
hAreas = gobjects(length(areaNames),1);
for ith_area = 1:length(areaNames)
	if isfield(parkingLotBoundaries,areaNames{ith_area})
		hAreas(ith_area) = fcn_INTERNAL_plotArea(ax, parkingLotBoundaries.(areaNames{ith_area}), areaNames{ith_area});
	end
end

% Let the user pick and trace areas, until done or until the figure is closed
areaIndex = 1;
while ishandle(figNum)
	areaIndex = fcn_INTERNAL_pickArea(areaNames, parkingLotBoundaries, areaIndex);
	if isempty(areaIndex) || ~ishandle(figNum)
		break;
	end
	thisName = areaNames{areaIndex};

	startingXY = [];
	if isfield(parkingLotBoundaries,thisName)
		startingXY = parkingLotBoundaries.(thisName);
	end

	% Remove the line of this area while the user is changing it
	delete(hAreas(areaIndex));

	% Trace the area. The name of the window shows which area this is.
	h_fig.Name = cat(2,'Tracing: ',thisName);
	tracedXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),('path'));

	% Keep the result. An area with no points left is taken out.
	newBoundaries = parkingLotBoundaries;
	if ~all(isnan(tracedXY),'all')
		newBoundaries.(thisName) = tracedXY;
	elseif isfield(newBoundaries,thisName)
		newBoundaries = rmfield(newBoundaries,thisName);
	end

	% Save now, so that no work is lost if something goes wrong later
	if ~isequaln(newBoundaries,parkingLotBoundaries)
		parkingLotBoundaries = newBoundaries;
		save(fileName,'parkingLotBoundaries');
	end

	if ishandle(figNum)
		h_fig.Name = nameOfFigure;
		if isfield(parkingLotBoundaries,thisName)
			hAreas(areaIndex) = fcn_INTERNAL_plotArea(ax, parkingLotBoundaries.(thisName), thisName);
		end
	end
end

% Put all areas into one matrix, with a gap between areas
pathXY = zeros(0,2);
for ith_area = 1:length(areaNames)
	if isfield(parkingLotBoundaries,areaNames{ith_area})
		if ~isempty(pathXY)
			pathXY = [pathXY; nan nan]; %#ok<AGROW>
		end
		pathXY = [pathXY; parkingLotBoundaries.(areaNames{ith_area})]; %#ok<AGROW>
	end
end
if isempty(pathXY)
	pathXY = [nan nan];
end

%% Plot the results (for debugging)?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____       _
%  |  __ \     | |
%  | |  | | ___| |__  _   _  __ _
%  | |  | |/ _ \ '_ \| | | |/ _` |
%  | |__| |  __/ |_) | |_| | (_| |
%  |_____/ \___|_.__/ \__,_|\__, |
%                            __/ |
%                           |___/
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if flag_do_plots
	% Nothing to do

end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end
end % Ends main function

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

%% fcn_INTERNAL_listAreaNames
function areaNames = fcn_INTERNAL_listAreaNames
% The kinds of area the user can pick, in the order of the list.
%
% EDIT HERE to add a kind. The names are the field names in the saved files,
% so changing or removing one does not change the files made before.

boundaryDefinitions = { ...
	'parkingLotOuterBoundaries',...
	'pavedParkingSurfaceBoundaries',...
	'unpavedParkingSurfaceBoundaries',...
	'noParkingBoundaries_physical', ...
	'noParkingBoundaries_implied', ...
	'parkingRestrictedBoundaries_handicapped', ...
	'parkingRestrictedBoundaries_special',...
	'pedestrianCrosswalkBoundaries_physical',...
	'pedestrianCrosswalkBoundaries_implied',...
	'pedestrianSidewalkBoundaries',...
	'bicycleLaneBoundaries',...
	'loadingAndUnloadingZoneBoundaries',... % Loading, unloading, passenger pick-up
	'shortTermParkingBoundaries',... % Short term parking
	'cartCorralBoundaries', ... % location of areas designated for returning shopping carts
	'buildingOrWallBoundaries', ... % a wall adjacent to parking lot that would prevent intrustion even if axle is not up against surface
	'entryTicketKioskBoundaries',...
	'exitTicketKioskBoundaries',...
	'entryGateBoundaries',...
	'exitGateBoundaries',...
	'entryGarageDoorBoundaries',...
	'exitGarageDoorBoundaries',...
	'EVchargingStationBoundaries'
	};

roadSurfaceFeatures = { ...
	'asphaltSurfaceBoundaries',...
	'concreteSurfaceBoundaries',...
	'unpavedSurfaceBoundaries',...
	'speedBump_physical',... semicircular shape that extends across road
	'speedHump_physical',... rectangular rise that extends across road
	'speedHill_physical',... a bump that sticks out of the road
	'raisedPedestrianCrosswalks_physical',...
	'raisedEntryExitKiosk_physical',...
	'pedestrianSidewalk_concrete',...
	'surfaceHazards', ... % potholes, uneven pavement, ice/snow
	'blindSpots', ... % areas with sensor blockage (large signage, pillars, blockage, etc)
	'waterDrainsGrills', ... % grilled drain areas (difficult for handicapped, high heels, etc.)
	'curbRamps',... % for handicapped access
	};

sensorModifyingElements = { ...
	'mirrors',... % for seeing around corners
	'lights',... % locations of lights
	};

areaNames = [boundaryDefinitions, roadSurfaceFeatures, sensorModifyingElements]';
end % Ends fcn_INTERNAL_listAreaNames

%% fcn_INTERNAL_loadBoundaries
function parkingLotBoundaries = fcn_INTERNAL_loadBoundaries(fileName)
% Loads the areas from the file. Returns an empty structure if there is no
% file yet. Stops if the file holds something else, since saving would erase
% it.
parkingLotBoundaries = struct;
if ~isfile(fileName)
	return;
end

variablesInFile = {whos('-file',fileName).name};
if ~isequal(variablesInFile,{'parkingLotBoundaries'})
	error('GetUserInputPath:notAParkingLotFile', ...
		['The file exists, but was not made by this function: %s\n' ...
		'It is left as it is. Please give another file name.'],fileName);
end
savedData = load(fileName,'parkingLotBoundaries');
parkingLotBoundaries = savedData.parkingLotBoundaries;
end % Ends fcn_INTERNAL_loadBoundaries

%% fcn_INTERNAL_plotArea
function hArea = fcn_INTERNAL_plotArea(ax, areaXY, areaName)
% Draws one area as a line
if isa(ax,'matlab.graphics.axis.GeographicAxes')
	hArea = geoplot(ax, areaXY(:,1), areaXY(:,2), '.-', 'DisplayName',areaName);
else
	hArea = plot(ax, areaXY(:,1), areaXY(:,2), '.-', 'DisplayName',areaName);
end
end % Ends fcn_INTERNAL_plotArea

%% fcn_INTERNAL_pickArea
function areaIndex = fcn_INTERNAL_pickArea(areaNames, parkingLotBoundaries, startIndex)
% Shows the list of areas in a small window, and waits until the user picks
% one. Returns empty if the user is finished or closes the window.

areaIndex = [];

% Mark the areas that have points already
labels = areaNames;
for ith_area = 1:length(areaNames)
	if isfield(parkingLotBoundaries,areaNames{ith_area})
		labels{ith_area} = cat(2,areaNames{ith_area},'  (traced)');
	end
end

h_picker = figure('Name','Pick an area to trace','NumberTitle','off', ...
	'MenuBar','none','ToolBar','none','Units','pixels', ...
	'Tag','GetUserInputPath_pickArea');
h_picker.Position(3:4) = [360 460]; % Width and height

listOfAreas = uicontrol(h_picker,'Style','listbox','String',labels, ...
	'Value',startIndex,'UserData',areaNames,'Tag','listOfAreas', ...
	'Position',[10 60 340 390]);
uicontrol(h_picker,'Style','pushbutton','String','Trace this area', ...
	'Tag','buttonTrace','Position',[10 15 165 35],'Callback',@pressTrace);
uicontrol(h_picker,'Style','pushbutton','String','Finish', ...
	'Tag','buttonFinish','Position',[185 15 165 35],'Callback',@pressFinish);

uiwait(h_picker); % Until a button is pressed or the window is closed

if ishandle(h_picker)
	delete(h_picker);
end

	function pressTrace(~,~)
		areaIndex = listOfAreas.Value;
		uiresume(h_picker);
	end

	function pressFinish(~,~)
		uiresume(h_picker);
	end
end % Ends fcn_INTERNAL_pickArea
