%% script_demo_GetUserInputPath_tryIt
% Demo: click a path of your own. One panel lists the mouse actions and keys;
% when it is closed, fcn_GetUserInputPath_getUserInputPath opens a figure to
% click in.
%
% DRAFT, not yet seen by Sean Brennan (2026_12_25)
%
% How to run: first run script_demo_GetUserInputPath from the repo root (it
% puts this repo's folders on the path), then either choose this demo from
% its menu, or type:
%       script_demo_GetUserInputPath_tryIt
%
% This demo needs a person: under matlab -batch only the panel is shown. The
% points clicked are in the variable pathXY afterward.
%
% This script was written on 2026_12_25 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.1 (2026-12-22)

% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write of the script, from the demo case that was in
%   % script_demo_GetUserInputPath

% TO-DO:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 2; % how long each step shows while playing

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_GetUserInputPath_getUserInputPath','file') || ~exist('fcn_GetUserInputPath_demoPanels','file')
	error('Run script_demo_GetUserInputPath first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, and the panel to start at
% The menu sets demoMenuChoice just before it runs this script, so the
% figure carries the option's number.
if exist('demoMenuChoice','var')
	demoLabel = sprintf('Demo %s', demoMenuChoice);
	clear demoMenuChoice
else
	demoLabel = 'Demo';
end
goalText = sprintf('%s: click a path of your own', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The panel
panels = fcn_INTERNAL_makePanel({'Panel 1 (goal): click a path of your own, with these actions'; ...
	['Press the ' char(215) ' button (or q) here, and a new figure opens to click in.']}, ...
	1, secondsPerStep, @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes));

%% Play the panel
fcn_GetUserInputPath_demoPanels(panels, Goal=goalText, FigureTag='script_demo_GetUserInputPath_tryIt', StartPanel=startPanel);

%% Click a path
% Nobody can click under matlab -batch, so this is skipped there
if ~batchStartupOptionUsed
	startingXY = []; % no points yet
	figNum = 10001;  % the figure to click in
	figure(figNum); clf;
	pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum));
	fprintf(1,'The points clicked are in the variable pathXY (%.0f rows).\n', size(pathXY,1));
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
function stepLines = fcn_INTERNAL_drawScene(demoAxes)
% A table of the mouse actions and keys, as text
stepLines = {};
actions = {
	'Left-click',                 'add a point';
	'Right-click',                'end this part; the next click starts a new one';
	'Drag a point',               'move it';
	'Drag away from points',      'move the view';
	'i',                          'insert a point at the mouse, in the nearest segment';
	'd',                          'delete the point closest to the mouse';
	'- (minus)',                  'remove the last point';
	'Return',                     'finish'};
xlim(demoAxes,[0 10]);
ylim(demoAxes,[0 10]);
set(demoAxes,'Visible','off');
numActions = size(actions,1);
for ith_action = 1:numActions
	rowY = 10*(numActions-ith_action+0.5)/numActions;
	text(demoAxes, 0, rowY, actions{ith_action,1}, 'FontWeight', 'bold', 'FontSize', 11);
	text(demoAxes, 3.8, rowY, actions{ith_action,2}, 'FontSize', 11);
end
end % Ends fcn_INTERNAL_drawScene
