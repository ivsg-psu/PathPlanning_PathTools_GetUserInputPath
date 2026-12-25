%% script_demo_GetUserInputPath_inputTypes
% Demo: the same three clicks, in each of the six input types of
% fcn_GetUserInputPath_getUserInputPath: what is drawn, and what is returned.
%
% DRAFT, not yet seen by Sean Brennan (2026_12_25)
%
% How to run: first run script_demo_GetUserInputPath from the repo root (it
% puts this repo's folders on the path), then either choose this demo from
% its menu, or type:
%       script_demo_GetUserInputPath_inputTypes
% To open it at a chosen panel, set demoStartPanel first:
%       demoStartPanel = 3; script_demo_GetUserInputPath_inputTypes
%
% No clicking is needed: the clicks were recorded, with the points the
% function returned for them (Data/README_DATA.md). The pictures are drawn by
% the function that draws while a person clicks,
% fcn_GetUserInputPath_updateDrawing.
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
secondsPerStep = 2; % how long each step shows while playing

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_GetUserInputPath_updateDrawing','file') || ~exist('fcn_GetUserInputPath_demoPanels','file')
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
goalText = sprintf('%s: the same three clicks, in six input types', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, loaded first
% One recording per input type, each with the fields InputType, Actions (the
% clicks) and PathXY (what the function returned)
demoData = load('demoRecordings_GetUserInputPath.mat','inputTypeRecordings');
inputTypeRecordings = demoData.inputTypeRecordings;
numTypes = numel(inputTypeRecordings);
clickXY = cell2mat(inputTypeRecordings(1).Actions(:,2));

% What to notice about each type, in the order of the recordings
sceneData.ClickXY = clickXY;
sceneData.Recordings = inputTypeRecordings;
sceneData.Notes = {
	'path: the points, joined by lines';
	'points: the same points, not joined';
	'patch: the same points, as a filled area';
	'aabb: a box. The third click moved its second corner, so the second click is gone';
	'directedpath: the points, joined by arrows';
	'onesidedsegment: one line with a visible side. The third click moved its second point'};

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): see what each input type draws, and which points it returns, for the same clicks'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({'Panel 2 (setup): three left-clicks, in this order'}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({'Panel 3: each input type in turn, as drawn while clicking'}, ...
	numTypes, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({'Panel 4 (summary): the six side by side, with the number of points each returns.'; ...
	'Notice: aabb and onesidedsegment are set by two points, so a third click moves the second.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(4))];

%% Play the panels
fcn_GetUserInputPath_demoPanels(panels, Goal=goalText, FigureTag='script_demo_GetUserInputPath_inputTypes', StartPanel=startPanel);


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
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex)
% Draws one stage (1 the goal, 2 the clicks, 3 one input type, 4 all six side
% by side) into cleared axes.
stepLines = {};
switch stage
	case 1
		fcn_INTERNAL_setLimits(demoAxes);
	case 2
		fcn_INTERNAL_setLimits(demoAxes);
		fcn_INTERNAL_drawClicks(demoAxes, sceneData.ClickXY, true);
		legend(demoAxes);
	case 3
		fcn_INTERNAL_setLimits(demoAxes);
		fcn_INTERNAL_drawClicks(demoAxes, sceneData.ClickXY, true);
		thisRecording = sceneData.Recordings(stepIndex);
		fcn_INTERNAL_drawType(demoAxes, thisRecording);
		legend(demoAxes);
		stepLines = {sceneData.Notes{stepIndex}; ...
			sprintf('Returned (%.0f points): %s', size(thisRecording.PathXY,1), fcn_INTERNAL_pointsAsText(thisRecording.PathXY))};
	case 4
		% Six small plots (tiles) in place of the one plot
		demoFigure = ancestor(demoAxes,'figure');
		plotBox = get(demoAxes,'InnerPosition'); % [left bottom width height]
		set(demoAxes,'Visible','off');
		tileWidth  = plotBox(3)/3;
		tileHeight = plotBox(4)/2;
		for ith_type = 1:numel(sceneData.Recordings)
			thisRecording = sceneData.Recordings(ith_type);
			thisColumn = mod(ith_type-1,3);
			thisRow = 1-floor((ith_type-1)/3); % 1 is the upper row
			tileAxes = axes('Parent',demoFigure,'Tag','demoPanels_tile','Units','normalized', ...
				'Position',[plotBox(1)+(thisColumn+0.06)*tileWidth, plotBox(2)+thisRow*tileHeight, 0.88*tileWidth, 0.80*tileHeight]);
			hold(tileAxes,'on');
			fcn_INTERNAL_setLimits(tileAxes);
			set(tileAxes,'XTickLabel',{},'YTickLabel',{},'Box','on');
			xlabel(tileAxes,'');
			ylabel(tileAxes,'');
			fcn_INTERNAL_drawClicks(tileAxes, sceneData.ClickXY, false);
			fcn_INTERNAL_drawType(tileAxes, thisRecording);
			title(tileAxes, sprintf('%s: %.0f points', thisRecording.InputType, size(thisRecording.PathXY,1)), 'FontSize', 9);
		end
end
end % Ends fcn_INTERNAL_drawScene

%% fcn_INTERNAL_setLimits
function fcn_INTERNAL_setLimits(targetAxes)
% The same view for every picture
grid(targetAxes,'on');
xlim(targetAxes,[0 10]);
ylim(targetAxes,[0 10]);
xlabel(targetAxes,'x');
ylabel(targetAxes,'y');
end % Ends fcn_INTERNAL_setLimits

%% fcn_INTERNAL_drawClicks
function fcn_INTERNAL_drawClicks(targetAxes, clickXY, flagShowNumbers)
% The places clicked, as circles, numbered in order
plot(targetAxes, clickXY(:,1), clickXY(:,2), 'o', 'MarkerSize', 13, 'LineWidth', 1.5, 'Color', [0 0.3 0.8], ...
	'DisplayName', 'Where the user clicked');
if flagShowNumbers
	for ith_click = 1:size(clickXY,1)
		text(targetAxes, clickXY(ith_click,1)+0.4, clickXY(ith_click,2)+0.5, sprintf('click %.0f', ith_click), 'Color', [0 0.3 0.8]);
	end
end
end % Ends fcn_INTERNAL_drawClicks

%% fcn_INTERNAL_drawType
function fcn_INTERNAL_drawType(targetAxes, thisRecording)
% Draws the returned points as the tool draws them. The tool's drawing
% function draws in the current axes of a figure, so these are made current.
thisFigure = ancestor(targetAxes,'figure');
set(thisFigure,'CurrentAxes',targetAxes);
fcn_GetUserInputPath_updateDrawing(thisRecording.PathXY, (thisRecording.InputType), ([]), (thisFigure));
end % Ends fcn_INTERNAL_drawType

%% fcn_INTERNAL_pointsAsText
function pointsText = fcn_INTERNAL_pointsAsText(pathXY)
% The points as text, for example "(2, 2) (7, 3)"
pointsText = strtrim(sprintf('(%.0f, %.0f) ', pathXY'));
end % Ends fcn_INTERNAL_pointsAsText
