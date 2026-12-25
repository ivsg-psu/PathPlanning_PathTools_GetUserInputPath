%% script_demo_GetUserInputPath_editPath
% Demo: change a path while clicking, with the keys and mouse actions of
% fcn_GetUserInputPath_getUserInputPath: insert, drag, delete, remove the last
% point, and make a gap.
%
% DRAFT, not yet seen by Sean Brennan (2026_12_25)
%
% How to run: first run script_demo_GetUserInputPath from the repo root (it
% puts this repo's folders on the path), then either choose this demo from
% its menu, or type:
%       script_demo_GetUserInputPath_editPath
% To open it at a chosen panel, set demoStartPanel first:
%       demoStartPanel = 3; script_demo_GetUserInputPath_editPath
%
% No clicking is needed: the actions were recorded, with the points the
% function held after each one (Data/README_DATA.md).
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
secondsPerStep = 2.5; % how long each step shows while playing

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
goalText = sprintf('%s: change a path while clicking', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, loaded first
% One recording after each action. Its Actions are all the actions so far,
% and its PathXY is the path the function held then.
demoData = load('demoRecordings_GetUserInputPath.mat','editRecordings');
editRecordings = demoData.editRecordings;

% The path before the first action and after each one
pathAfter = [{editRecordings(1).StartingXY}, {editRecordings.PathXY}];

% Where the mouse was at each action: one place, or two for a drag
mousePlaces = cellfun(@(place) reshape(place,2,[])', editRecordings(end).Actions(:,2), 'UniformOutput', false);

sceneData.PathAfter = pathAfter;
sceneData.MousePlaces = mousePlaces;

%% The panels: one per step of the story
drawAfter = @(actionCount) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, actionCount+stepIndex-1);
drawSummary = @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, -1);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): change a path without starting over'; ...
	'The path so far: four points. It was given as starting points, but could have been clicked.'}, ...
	1, secondsPerStep, drawAfter(0)); ...
	fcn_INTERNAL_makePanel({'Panel 2: the i key inserts a point at the mouse, in the nearest segment'}, ...
	1, secondsPerStep, drawAfter(1)); ...
	fcn_INTERNAL_makePanel({'Panel 3: press the mouse button on a point and drag, to move it'}, ...
	1, secondsPerStep, drawAfter(2)); ...
	fcn_INTERNAL_makePanel({'Panel 4: the d key deletes the point closest to the mouse'}, ...
	1, secondsPerStep, drawAfter(3)); ...
	fcn_INTERNAL_makePanel({'Panel 5: the minus key removes the last point, wherever the mouse is'}, ...
	1, secondsPerStep, drawAfter(4)); ...
	fcn_INTERNAL_makePanel({'Panel 6: a right-click ends this part of the path; the next clicks start a new one'}, ...
	3, secondsPerStep, drawAfter(5)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 7 (summary): the function returns %.0f rows; the [NaN NaN] row is the gap between the two parts.', size(pathAfter{end},1)); ...
	'Notice: the Return key finishes, and gives back the points as they are then.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawSummary)];

%% Play the panels
fcn_GetUserInputPath_demoPanels(panels, Goal=goalText, FigureTag='script_demo_GetUserInputPath_editPath', StartPanel=startPanel);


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
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, actionCount)
% Draws the path after so many actions, with the path before the last action
% in grey, into cleared axes. For the summary (actionCount -1), draws the
% final path beside the path at the start.
flagSummary = actionCount<0;
if flagSummary
	actionCount = numel(sceneData.PathAfter)-1; % after all actions
end
grid(demoAxes,'on');
xlim(demoAxes,[0 10]);
ylim(demoAxes,[0 10]);
xlabel(demoAxes,'x');
ylabel(demoAxes,'y');

if actionCount>=1
	if flagSummary
		pathBefore = sceneData.PathAfter{1}; % the first cell is before any action
		beforeName = 'The path at the start';
	else
		pathBefore = sceneData.PathAfter{actionCount};
		beforeName = 'Before this action';
	end
	plot(demoAxes, pathBefore(:,1), pathBefore(:,2), '--o', 'Color', [0.6 0.6 0.6], 'LineWidth', 1.5, ...
		'DisplayName', beforeName);
end

% The path now, drawn by the function that draws while a person clicks. It
% draws in the current axes of a figure, so these are made current.
pathNow = sceneData.PathAfter{actionCount+1};
thisFigure = ancestor(demoAxes,'figure');
set(thisFigure,'CurrentAxes',demoAxes);
hPath = fcn_GetUserInputPath_updateDrawing(pathNow, ('path'), ([]), (thisFigure));
set(hPath,'LineWidth',2,'MarkerSize',18);

if actionCount>=1 && ~flagSummary
	places = sceneData.MousePlaces{actionCount};
	plot(demoAxes, places(:,1), places(:,2), ':+', 'Color', [0 0.3 0.8], 'MarkerSize', 16, 'LineWidth', 2, ...
		'DisplayName', 'The mouse');
end
legend(demoAxes);

stepLines = {};
if ~flagSummary
	numGaps = sum(isnan(pathNow(:,1)));
	stepLines = {sprintf('Now %.0f points%s', size(pathNow,1)-numGaps, repmat(' and a gap',1,numGaps))};
end
end % Ends fcn_INTERNAL_drawScene
