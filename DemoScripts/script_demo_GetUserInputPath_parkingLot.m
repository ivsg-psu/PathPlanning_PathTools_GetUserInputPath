%% script_demo_GetUserInputPath_parkingLot
% Demo: trace the areas of a parking lot into one file, with
% fcn_GetUserInputPath_getUserInputParkingLot.
%
% DRAFT, not yet seen by Sean Brennan (2026_12_25)
%
% How to run: first run script_demo_GetUserInputPath from the repo root (it
% puts this repo's folders on the path), then either choose this demo from
% its menu, or type:
%       script_demo_GetUserInputPath_parkingLot
% To open it at a chosen panel, set demoStartPanel first:
%       demoStartPanel = 3; script_demo_GetUserInputPath_parkingLot
%
% No clicking is needed: the clicks were recorded, with the areas the
% function saved for them (Data/README_DATA.md). The parking lot is a made-up
% drawing.
%
% It shows its work as panels in one figure, played by
% fcn_GetUserInputPath_demoPanels: the text at the top narrates each panel,
% and the buttons along the bottom go back and forward, pause, and change
% speed. It ends when the reader presses Close (or q, or Escape) or closes
% the figure.
%
% This script was written on 2026_12_25 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.1 (2026-12-22)

% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write of the script

% TO-DO:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 2;    % how long each step shows while playing
secondsPerClick = 0.7; % how long each click shows while an area is traced

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_GetUserInputPath_getUserInputParkingLot','file') || ~exist('fcn_GetUserInputPath_demoPanels','file')
	error('Run script_demo_GetUserInputPath first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, and the panel to start at
% The menu sets demoMenuChoice just before it runs this script, so the
% figure carries the option's number. A reader (or an explanation file)
% may set demoStartPanel to open the demo at that panel.
if exist('demoMenuChoice','var')
	demoLabel = sprintf('Demo %s', demoMenuChoice);
	clear demoMenuChoice
else
	demoLabel = 'Demo';
end
goalText = sprintf('%s: trace the areas of a parking lot into one file', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, loaded first
% What the function saved: one structure, with one field per traced area
demoData = load('demoRecordings_GetUserInputPath.mat','parkingLotRecording');
parkingLotBoundaries = demoData.parkingLotRecording.ParkingLotBoundaries;
areaNames = fieldnames(parkingLotBoundaries);
numClicks = cellfun(@(areaName) size(parkingLotBoundaries.(areaName),1), areaNames);

sceneData.ParkingLotBoundaries = parkingLotBoundaries;
sceneData.AreaNames = areaNames;
sceneData.ShortNames = {'Outer boundary','Crosswalk','Speed bump'}; % for the legend, in the same order

%% The panels: one per step of the story
drawStage = @(numAreasDone, isTracing) @(demoAxes, stepIndex) ...
	fcn_INTERNAL_drawScene(demoAxes, sceneData, numAreasDone, isTracing*stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): record where each area of a parking lot is, by kind, in one file'}, ...
	1, secondsPerStep, drawStage(0,false)); ...
	fcn_INTERNAL_makePanel({'Panel 2 (setup): a made-up lot, with a crosswalk (stripes) and a speed bump (yellow).'; ...
	'The function shows a list of 37 kinds of area; pick one, then trace it in the figure.'}, ...
	1, secondsPerStep, drawStage(0,false)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 3: pick "%s", and click its corners', areaNames{1})}, ...
	numClicks(1), secondsPerClick, drawStage(0,true)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: pick "%s", and click its corners', areaNames{2})}, ...
	numClicks(2), secondsPerClick, drawStage(1,true)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5: pick "%s", and click its corners', areaNames{3})}, ...
	numClicks(3), secondsPerClick, drawStage(2,true)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 6 (summary): the file holds one structure, parkingLotBoundaries, with %.0f fields, one per area.', numel(areaNames)); ...
	'Notice: the file is saved after every area, and opens again later to add or change areas.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(3,false))];

%% Play the panels
fcn_GetUserInputPath_demoPanels(panels, Goal=goalText, FigureTag='script_demo_GetUserInputPath_parkingLot', StartPanel=startPanel);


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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_makePanel
function panel = fcn_INTERNAL_makePanel(lines, numSteps, secondsPerStep, drawFunction)
% One panel, with the fields fcn_GetUserInputPath_demoPanels reads
panel.Lines = lines;
panel.Nsteps = numSteps;
panel.Seconds = secondsPerStep;
panel.DrawFcn = drawFunction;
end % Ends fcn_INTERNAL_makePanel

%% fcn_INTERNAL_drawScene
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, numAreasDone, numClicksNow)
% Draws the lot, the areas already traced, and the first clicks of the next
% area (0 for none), into cleared axes.
stepLines = {};
fcn_INTERNAL_drawLot(demoAxes);

areaColors = [0 0.3 0.8; 0.85 0.1 0.1; 0.1 0.55 0.1];
hAreas = gobjects(0);
for ith_area = 1:numAreasDone
	areaXY = sceneData.ParkingLotBoundaries.(sceneData.AreaNames{ith_area});
	hAreas(end+1) = plot(demoAxes, areaXY(:,1), areaXY(:,2), '.-', 'Color', areaColors(ith_area,:), ...
		'LineWidth', 2.5, 'MarkerSize', 18, 'DisplayName', sceneData.ShortNames{ith_area}); %#ok<AGROW>
end

if numClicksNow>0
	thisName = sceneData.AreaNames{numAreasDone+1};
	areaXY = sceneData.ParkingLotBoundaries.(thisName)(1:numClicksNow,:);
	hAreas(end+1) = plot(demoAxes, areaXY(:,1), areaXY(:,2), '.-', 'Color', areaColors(numAreasDone+1,:), ...
		'LineWidth', 2.5, 'MarkerSize', 18, 'DisplayName', sceneData.ShortNames{numAreasDone+1});
	plot(demoAxes, areaXY(end,1), areaXY(end,2), '+', 'Color', 'k', 'MarkerSize', 18, 'LineWidth', 2);
	stepLines = {sprintf('Click %.0f', numClicksNow)};
end

if ~isempty(hAreas)
	legend(demoAxes, hAreas);
end
end % Ends fcn_INTERNAL_drawScene

%% fcn_INTERNAL_drawLot
function fcn_INTERNAL_drawLot(demoAxes)
% A made-up parking lot: asphalt, parking lines at the top and bottom, a
% crosswalk and a speed bump
xlim(demoAxes,[0 10]);
ylim(demoAxes,[0 10]);
xlabel(demoAxes,'x');
ylabel(demoAxes,'y');
patch(demoAxes, [1 9 9 1], [1 1 9 9], [0.82 0.82 0.82], 'EdgeColor', 'none');

% Parking lines, left out where the crosswalk is
for lineX = [1.5:0.7:3.6, 6.4:0.7:8.5]
	plot(demoAxes, [lineX lineX], [1 3], 'w-', 'LineWidth', 2);
end
for lineX = 1.5:0.7:8.5
	plot(demoAxes, [lineX lineX], [7 9], 'w-', 'LineWidth', 2);
end

% The crosswalk's stripes
for stripeY = 1.1:0.4:3.8
	patch(demoAxes, [4.5 5.5 5.5 4.5], stripeY+[0 0 0.2 0.2], [1 1 1], 'EdgeColor', 'none');
end

% The speed bump
patch(demoAxes, [6.8 7.2 7.2 6.8], [4.4 4.4 5.6 5.6], [1 0.85 0.2], 'EdgeColor', 'none');
end % Ends fcn_INTERNAL_drawLot
