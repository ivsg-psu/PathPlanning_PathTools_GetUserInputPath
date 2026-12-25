% script_test_fcn_GetUserInputPath_getUserInputParkingLot
% This is a script to exercise the function:
% fcn_GetUserInputPath_getUserInputParkingLot.m
%
% This script was written on 2020_10_15 by S. Brennan
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% As: script_test_fcn_GetUserInputPath_getUserInputParkingLot
%
% 2020_10_15 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally
%
% 2026_02_12 by Sean Brennan, sbrennan@psu.edu
% - standardized script format
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_GetUserInputPath_getUserInputParkingLot
%   % * Added cases 20001 to 20007, where a timer picks the areas and makes
%   %   % the clicks, so that the function is tested automatically
%   % * Removed the demo cases that gave starting points as the first input:
%   %   % the first input is the name of the file
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_GetUserInputPath_getUserInputParkingLot
%   % * Added case 20008: the recorded clicks that the demo shows

% TO-DO:
%
% 2026_02_12 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Set up the workspace
close all

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 1

close all;
fprintf(1,'Figure: 1XXXXXX: DEMO cases - all are interactive so commented out\n');

if 1==0
	%% DEMO case: basic example
	figNum = 10001;
	titleString = sprintf('DEMO case: basic example ');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	% The file to save in. If it exists already, its areas are opened for
	% editing.
	fileNameLaneBoundaries = fullfile(pwd,'Data','parkingBoundaries_ReberParkingLot.mat');
	pathXY = fcn_GetUserInputPath_getUserInputParkingLot( fileNameLaneBoundaries, (figNum));

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);

	%% DEMO case: tracing on a map
	figNum = 10002;
	titleString = sprintf('DEMO case: tracing on a map');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	% Make a map, zoomed in on a parking lot
	fcn_plotRoad_plotLL([],[],(figNum));
	set(gca,'MapCenter',[40.793695059681355 -77.864213807810174],'ZoomLevel',20);

	% The points in the file will be [Latitude Longitude]
	fileNameLaneBoundaries = fullfile(pwd,'Data','parkingBoundaries_ReberParkingLot.mat');
	pathXY = fcn_GetUserInputPath_getUserInputParkingLot( fileNameLaneBoundaries, (figNum));

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);
end

%% Test cases start here. These are very simple, usually trivial
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  _______ ______  _____ _______ _____
% |__   __|  ____|/ ____|__   __/ ____|
%    | |  | |__  | (___    | | | (___
%    | |  |  __|  \___ \   | |  \___ \
%    | |  | |____ ____) |  | |  ____) |
%    |_|  |______|_____/   |_| |_____/
%
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=TESTS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 2

close all;
fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% TEST case: two areas are saved under their names in a new file
figNum = 20001;
titleString = sprintf('TEST case: two areas are saved under their names in a new file');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

fileName = cat(2,tempname,'.mat');
cleanupFile = onCleanup(@() fcn_INTERNAL_removeFile(fileName));

% Each row is one area: its name, then the clicks that trace it
steps = {...
	'speedBump_physical',        {'click',[7 7]; 'click',[8 7]}; ...
	'parkingLotOuterBoundaries', {'click',[1 1]; 'click',[9 1]; 'rightclick',[5 5]; 'click',[9 9]}};
pathXY = fcn_INTERNAL_runWithSteps(fileName, figNum, steps);

% Check the file: one structure, with one field per traced area
savedData = load(fileName);
assert(isequal(fieldnames(savedData),{'parkingLotBoundaries'}));
assert(isequal(sort(fieldnames(savedData.parkingLotBoundaries)),sort(steps(:,1))));
outerXY = savedData.parkingLotBoundaries.parkingLotOuterBoundaries;
bumpXY  = savedData.parkingLotBoundaries.speedBump_physical;
assert(isequal(isnan(outerXY(:,1)),logical([0;0;1;0])));
assert(max(abs(outerXY([1 2 4],:)-[1 1; 9 1; 9 9]),[],'all')<0.05);
assert(max(abs(bumpXY-[7 7; 8 7]),[],'all')<0.05);

% The output holds all areas, in the order of the list, with gaps between
assert(isequaln(pathXY,[outerXY; nan nan; bumpXY]));

%% TEST case: an existing file is opened for editing
figNum = 20002;
titleString = sprintf('TEST case: an existing file is opened for editing');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

fileName = cat(2,tempname,'.mat');
cleanupFile = onCleanup(@() fcn_INTERNAL_removeFile(fileName));
parkingLotBoundaries = struct('mirrors',[2 2],'lights',[3 3; 4 4]);
save(fileName,'parkingLotBoundaries');

% Add one point to the first area, and leave the second one alone
fcn_INTERNAL_runWithSteps(fileName, figNum, {'mirrors',{'click',[6 6]}});

savedData = load(fileName);
assert(max(abs(savedData.parkingLotBoundaries.mirrors-[2 2; 6 6]),[],'all')<0.05);
assert(isequal(savedData.parkingLotBoundaries.lights,[3 3; 4 4]));

%% TEST case: an area with no points left is taken out of the file
figNum = 20003;
titleString = sprintf('TEST case: an area with no points left is taken out of the file');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

fileName = cat(2,tempname,'.mat');
cleanupFile = onCleanup(@() fcn_INTERNAL_removeFile(fileName));
parkingLotBoundaries = struct('mirrors',[2 2],'lights',[3 3; 4 4]);
save(fileName,'parkingLotBoundaries');

% The hyphen key removes the last point, here the only one
fcn_INTERNAL_runWithSteps(fileName, figNum, {'mirrors',{'hyphen',[5 5]}});

savedData = load(fileName);
assert(isequal(savedData.parkingLotBoundaries,struct('lights',[3 3; 4 4])));

%% TEST case: finishing without tracing writes no file
figNum = 20004;
titleString = sprintf('TEST case: finishing without tracing writes no file');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

fileName = cat(2,tempname,'.mat');
pathXY = fcn_INTERNAL_runWithSteps(fileName, figNum, cell(0,2));

assert(isequaln(pathXY,[nan nan]));
assert(~isfile(fileName));

%% TEST case: a file with other data gives an error and is left alone
figNum = 20005;
titleString = sprintf('TEST case: a file with other data gives an error and is left alone');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

fileName = cat(2,tempname,'.mat');
cleanupFile = onCleanup(@() fcn_INTERNAL_removeFile(fileName));
otherData = 1:3;
save(fileName,'otherData');

errorID = '';
try
	fcn_INTERNAL_runWithSteps(fileName, figNum, {'mirrors',{'click',[6 6]}});
catch ME
	errorID = ME.identifier;
end
assert(strcmp(errorID,'GetUserInputPath:notAParkingLotFile'));
assert(isequal(load(fileName),struct('otherData',1:3)));

%% TEST case: a missing folder gives an error before any tracing
figNum = 20006;
titleString = sprintf('TEST case: a missing folder gives an error before any tracing');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

errorID = '';
try
	fcn_INTERNAL_runWithSteps(fullfile(tempname,'lot.mat'), figNum, {'mirrors',{'click',[6 6]}});
catch ME
	errorID = ME.identifier;
end
assert(strcmp(errorID,'GetUserInputPath:folderNotFound'));

%% TEST case: tracing on a map saves latitudes and longitudes
figNum = 20007;
titleString = sprintf('TEST case: tracing on a map saves latitudes and longitudes');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

fileName = cat(2,tempname,'.mat');
cleanupFile = onCleanup(@() fcn_INTERNAL_removeFile(fileName));
steps = {...
	'mirrors',{'click',[40.793 -77.866]}; ...
	'lights', {'click',[40.797 -77.864]}};
pathXY = fcn_INTERNAL_runWithSteps(fileName, figNum, steps);

assert(isequal(size(pathXY),[3 2]));
assert(max(abs(pathXY([1 3],:)-[40.793 -77.866; 40.797 -77.864]),[],'all')<0.0002);

%% TEST case: the recorded clicks of the parking-lot demo still give the recorded areas
figNum = 20008;
titleString = sprintf('TEST case: the recorded clicks of the parking-lot demo still give the recorded areas');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The demo in DemoScripts draws this recording (see Data/README_DATA.md)
dataFolder = fullfile(fileparts(fileparts(which('fcn_GetUserInputPath_getUserInputPath'))),'Data');
recorded = load(fullfile(dataFolder,'demoRecordings_GetUserInputPath.mat'));
fileName = cat(2,tempname,'.mat');
cleanupFile = onCleanup(@() fcn_INTERNAL_removeFile(fileName));
fcn_INTERNAL_runWithSteps(fileName, figNum, recorded.parkingLotRecording.Steps);

savedData = load(fileName);
expected = recorded.parkingLotRecording.ParkingLotBoundaries;
assert(isequal(fieldnames(savedData.parkingLotBoundaries),fieldnames(expected)));
for thisName = fieldnames(expected)'
	difference = savedData.parkingLotBoundaries.(thisName{1})-expected.(thisName{1});
	assert(max(abs(difference),[],'all','omitnan')<0.05);
end

%% Fast Mode Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Fast%20Mode%20Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 8

close all;
fprintf(1,'Figure: 8XXXXXX: FAST mode cases - none because this is a plotting function\n');

%% BUG cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% All bug case figures start with the number 9

% close all;

%% BUG

%% Fail conditions
if 1==0
    %

end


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

%% fcn_INTERNAL_runWithSteps
function pathXY = fcn_INTERNAL_runWithSteps(fileName, figNum, steps)
% Runs the function while a timer picks areas and traces them, as a person
% would
%
% steps is an Nx2 cell array, one area per row. The first column is the name
% of the area to pick. The second is an Mx2 cell array of actions: 'click',
% 'rightclick' or the name of a key, then where the mouse is. Locations with a
% negative second value are [Latitude Longitude], and make a map.

fig_handle = figure(figNum);
clf(fig_handle);
if ~isempty(steps) && steps{1,2}{1,2}(2)<0
	ax = geoaxes(fig_handle,'Basemap','none');
	geolimits(ax,[40.79 40.80],[-77.87 -77.86]);
else
	ax = axes(fig_handle);
	xlim(ax,[0 10]);
	ylim(ax,[0 10]);
end
drawnow;

stepTimer = timer('ExecutionMode','fixedSpacing','StartDelay',0.3,'Period',0.3, ...
	'UserData',struct('window','','Nticks',0,'Npicked',0,'message',''), ...
	'TimerFcn',@(thisTimer,~) fcn_INTERNAL_doStep(thisTimer, figNum, steps));
cleanupTimer = onCleanup(@() fcn_INTERNAL_removeTimer(stepTimer)); %#ok<NASGU>
start(stepTimer);

pathXY = fcn_GetUserInputPath_getUserInputParkingLot((fileName),(figNum));

if ~isempty(stepTimer.UserData.message)
	error('A step failed: %s',stepTimer.UserData.message);
end
end % Ends fcn_INTERNAL_runWithSteps

%% fcn_INTERNAL_doStep
function fcn_INTERNAL_doStep(thisTimer, figNum, steps)
% Called by the timer. Looks at which window is waiting for the person: the
% list of areas, or the figure to trace in. Acts the second time it sees the
% same window, when that window is surely waiting.
data = thisTimer.UserData;
picker = findall(groot,'Type','figure','Tag','GetUserInputPath_pickArea');
fig_handle = findall(groot,'Type','figure','Number',figNum);

if ~isempty(picker)
	window = 'picker';
elseif ~isempty(fig_handle) && ~isempty(fig_handle.WindowButtonDownFcn)
	window = 'figure';
else
	window = '';
end

if ~strcmp(window,data.window)
	data.window = window;
	data.Nticks = 0;
end
data.Nticks = data.Nticks+1;

try
	if strcmp(window,'picker') && data.Nticks==2
		if data.Npicked<size(steps,1)
			% Pick the next area, and press the button to trace it
			data.Npicked = data.Npicked+1;
			listOfAreas = findall(picker,'Tag','listOfAreas');
			listOfAreas.Value = find(strcmp(listOfAreas.UserData,steps{data.Npicked,1}));
			button = findall(picker,'Tag','buttonTrace');
		else
			button = findall(picker,'Tag','buttonFinish');
		end
		thisTimer.UserData = data;
		feval(button.Callback,button,[]);
	elseif strcmp(window,'figure') && data.Nticks>=2
		thisTimer.UserData = data;
		if data.Nticks==2
			fcn_INTERNAL_doActions(fig_handle, steps{data.Npicked,2});
		end
		uiresume(fig_handle);
	end
catch ME
	data.message = ME.message;
	uiresume(fig_handle); % So that a test cannot hang
end
thisTimer.UserData = data;
end % Ends fcn_INTERNAL_doStep

%% fcn_INTERNAL_doActions
function fcn_INTERNAL_doActions(fig_handle, actions)
% Clicks and presses keys in the figure
for ith_action = 1:size(actions,1)
	thisAction = actions{ith_action,1};
	fcn_INTERNAL_moveMouse(fig_handle, actions{ith_action,2});
	switch thisAction
		case {'click','rightclick'}
			if strcmp(thisAction,'click')
				fig_handle.SelectionType = 'normal';
			else
				fig_handle.SelectionType = 'alt';
			end
			feval(fig_handle.WindowButtonDownFcn, fig_handle, []);
			feval(fig_handle.WindowButtonUpFcn, fig_handle, []);
		otherwise
			feval(fig_handle.WindowKeyPressFcn, fig_handle, struct('Key',thisAction));
	end
end
end % Ends fcn_INTERNAL_doActions

%% fcn_INTERNAL_moveMouse
function fcn_INTERNAL_moveMouse(fig_handle, location)
% Tells the figure that the mouse is at a location in the axes. The real
% mouse does not move.
ax = fig_handle.CurrentAxes;
if isa(ax,'matlab.graphics.axis.GeographicAxes')
	[limitsVertical, limitsHorizontal] = geolimits(ax);
	location = location([2 1]); % Longitude is horizontal, latitude is vertical
else
	limitsHorizontal = ax.XLim;
	limitsVertical   = ax.YLim;
end
drawnow; % Update the layout, since titles can move the axes
axesPosition = getpixelposition(ax,true); % [left bottom width height]
fractionAcross = (location(1)-limitsHorizontal(1))/diff(limitsHorizontal);
fractionUp     = (location(2)-limitsVertical(1))/diff(limitsVertical);
fig_handle.CurrentPoint = axesPosition(1:2) + [fractionAcross fractionUp].*axesPosition(3:4);
end % Ends fcn_INTERNAL_moveMouse

%% fcn_INTERNAL_removeTimer
function fcn_INTERNAL_removeTimer(thisTimer)
% Stops and deletes the timer, also when the test fails
stop(thisTimer);
delete(thisTimer);
end % Ends fcn_INTERNAL_removeTimer

%% fcn_INTERNAL_removeFile
function fcn_INTERNAL_removeFile(fileName)
% Deletes a temporary file that a test made
if isfile(fileName)
	delete(fileName);
end
end % Ends fcn_INTERNAL_removeFile
