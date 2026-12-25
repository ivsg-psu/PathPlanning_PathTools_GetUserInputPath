% script_test_fcn_GetUserInputPath_getUserInputPath
% This is a script to exercise the function:
% fcn_GetUserInputPath_getUserInputPath.m
%
% This script was written on 2020_10_15 by S. Brennan 
% This script was extended on 2026_05_15, 2026_05_20, 2026_05_27, and 2026_06_08 by Jaime Rodriguez
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% As: script_test_fcn_GetUserInputPath_getUserInputPath
%
% 2020_10_15 by Sean Brennan, sbrennan@psu.edu
% - wrote the code originally
%
% 2026_02_12 by Sean Brennan, sbrennan@psu.edu
% - standardized script format
%
% 2026_05_15 by Jaime Rodriguez
% - In script_test_fcn_GetUserInputPath_getUserInputPath
%   % * Added interactive demo cases for the new inputType argument:
%   %   % 'path', 'points', 'patch' and 'aabb'.
%   % * Updated the test script to match the new function signature by adding interactive
%   %   % demo cases for the new inputType argument. 
%   % * The script now includes demos for path, points, patch and aabb and patch mode with fewer than 3 points. 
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
% - In script_test_fcn_GetUserInputPath_getUserInputPath
%   % * The 'i' input does work
%   % * DeleteD 10008 example
%   % * The aabb mode seems to only allow one AABB to be entered. This is
%   fine and makes sense, see for example test 20005, but seems like we
%   should document this in the header comments--SOLVED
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
% 2026_06_08 by Jaime Rodriguez
% - In script_test_fcn_GetUserInputPath_getUserInputPath
%   % * Updated directedpath demo case 10012 after fixing GeographicAxes
%   %   point-dragging behavior. Previously, dragging an existing point on
%   %   the map could break the plotted path.
%   % * Updated onesidedsegment demo case 10004 after adding support for
%   %   multiple independent one-sided segments separated by right-click
%   %   [NaN NaN] rows.
%
% 2026_06_27 by Sean Brennan, sbrennan@psu.edu
% - In script_test_fcn_GetUserInputPath_getUserInputPath
%   % * Added Case 10014 to debug zoom in and zoom out bug in geoplotting
%   % * Added Case 10016 to debug passing of plot with prior existing data
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_GetUserInputPath_getUserInputPath
%   % * Turned on case 20002 (wrong input type), which needs no clicks
%   % * Added cases 20011 to 20018, where a timer makes the clicks and key
%   %   % presses, so that every input type is tested automatically
%   % * Added BUG cases 90001 to 90004: box from clicked corners, box from
%   %   % starting points, and a figure that already has a legend or a title
%   % * Renumbered the second case 20005 to 20006
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_GetUserInputPath_getUserInputPath
%   % * Added cases 20019 to 20022: a box given back as starting points,
%   %   % inserting in one of several subpaths, dragging a point, and the
%   %   % recorded clicks that the demos show
%   % * Added BUG case 90005: another figure is the current one

% TO-DO:
%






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

% Commented out since automatic testing will not work with manual inputs
if 1==0
	%% DEMO case: basic example
	figNum = 10001;
	titleString = sprintf('DEMO case: basic example ');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	startingXY = [];
	pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum));

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);

	% Check variable values
	% User defined

	% % Make sure plot opened up
	% assert(isequal(get(gcf,'Number'),figNum));

	%% DEMO case: explicit path inputType
	figNum = 10002;
	titleString = sprintf('DEMO case: explicit path inputType');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	startingXY = [];
	pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),'path');

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);    

   
 %% DEMO case: directedpath inputType in normal XY axes
	figNum = 10003;
	titleString = sprintf('DEMO case: directedpath inputType in normal XY axes');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;
	axis equal;
	grid on;
	hold on;

	startingXY = [
		];

	pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),'directedpath');

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);

    %% DEMO case: onesidedsegment inputType in normal XY axes
	figNum = 10004;
	titleString = sprintf('DEMO case: onesidedsegment inputType in normal XY axes');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;
	axis equal;
	grid on;
	hold on;

	startingXY = [];

	pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),'onesidedsegment');

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);

    %% DEMO case: points inputType
	figNum = 10005;
	titleString = sprintf('DEMO case: points inputType');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	startingXY = [];
	pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),'points');

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);

    
    %% DEMO case: explicit patch inputType with initial points
	figNum = 10006;
	titleString = sprintf('DEMO case: explicit path inputType with initial points');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	startingXY = [0 0; 0 1; 1 1];
	pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),'patch');

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);    


 	%% DEMO case: patch inputType with fewer than 3 points
	figNum = 10007;
	titleString = sprintf('DEMO case: patch inputType with fewer than 3 points');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	startingXY = [
		0 0
		1 1
		];

	pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),'patch');

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);


	%% DEMO case: starting with initial points
	figNum = 10008;
	titleString = sprintf('DEMO case: starting with initial points');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	startingXY = rand(10,2);
	pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum));

	% sgtitle(titleString, 'Interpreter','none');

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);

	% Check variable values
	% User defined

	% % Make sure plot opened up
	% assert(isequal(get(gcf,'Number'),figNum));

	%% DEMO case: hello world
	figNum = 10009;
	titleString = sprintf('DEMO case: hello world');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	startingXY = [
		0.1743    0.8815
		0.1752    0.7835
		NaN       NaN
		0.1734    0.8346
		0.2113    0.8346
		NaN       NaN
		0.2095    0.8758
		0.2149    0.7878
		NaN       NaN
		0.2374    0.8772
		0.2392    0.7878
		NaN       NaN
		0.2401    0.7878
		0.2716    0.7878
		NaN       NaN
		0.2383    0.8275
		0.2707    0.8289
		NaN       NaN
		0.2401    0.8715
		0.2698    0.8729
		NaN       NaN
		0.2914    0.8715
		0.2941    0.7864
		0.3356    0.7835
		NaN       NaN
		0.3536    0.8616
		0.3599    0.7920
		0.3959    0.7935
		NaN       NaN
		0.4419    0.8758
		0.4221    0.8573
		0.4167    0.8289
		0.4194    0.8105
		0.4329    0.7935
		0.4500    0.7906
		0.4608    0.7991
		0.4626    0.8261
		0.4590    0.8616
		0.4536    0.8744
		0.4455    0.8758
		NaN       NaN
		0.1761    0.7083
		0.2032    0.6118
		0.2248    0.6529
		0.2455    0.6259
		0.2689    0.7154
		NaN       NaN
		0.3122    0.6941
		0.2986    0.6728
		0.2941    0.6245
		0.3050    0.6004
		0.3365    0.6103
		0.3491    0.6316
		0.3464    0.6756
		0.3266    0.6955
		0.3131    0.6955
		NaN       NaN
		0.3752    0.7040
		0.3806    0.6047
		NaN       NaN
		0.3752    0.6998
		0.4032    0.6969
		0.4113    0.6728
		0.3788    0.6558
		0.4221    0.6174
		NaN       NaN
		0.4419    0.7083
		0.4500    0.6132
		0.4959    0.6118
		NaN       NaN
		0.5077    0.7182
		0.5194    0.6146
		0.5392    0.6203
		0.5527    0.6259
		0.5581    0.6444
		0.5590    0.6643
		0.5545    0.6813
		0.5509    0.6983
		0.5437    0.7182
		0.5401    0.7225
		0.5302    0.7253
		0.5194    0.7253
		0.5104    0.7253
		NaN       NaN
		];
	pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum));

	% sgtitle(titleString, 'Interpreter','none');

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);

	% Check variable values
	% User defined

	% % Make sure plot opened up
	% assert(isequal(get(gcf,'Number'),figNum));


	%% DEMO case: testing with geoplot
	figNum = 10010;
	titleString = sprintf('DEMO case: testing with geoplot');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	fcn_plotRoad_plotLL([],[],(figNum));
	set(gca,'MapCenter',[40.793695059681355 -77.864213807810174],'ZoomLevel',20);

	startingXY = [];
	pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum));

	% sgtitle(titleString, 'Interpreter','none');

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);

	% Check variable values
	% User defined

	% % Make sure plot opened up
	% assert(isequal(get(gcf,'Number'),figNum));

	%% DEMO case: directedpath inputType with geoplot
	figNum = 10012;
	titleString = sprintf('DEMO case: directedpath inputType with geoplot');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

    fcn_plotRoad_plotLL([],[],(figNum));
    set(gca,'MapCenter',[40.793695059681355 -77.864213807810174],'ZoomLevel',20);

    startingXY = [
        40.79385 -77.8646
        40.79375 -77.8643
        40.79355 -77.864
        ];

    pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),'directedpath');

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);

    %% DEMO case: onesidedsegment inputType with geoplot
	figNum = 10013;
	titleString = sprintf('DEMO case: onesidedsegment inputType with geoplot');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	fcn_plotRoad_plotLL([],[],(figNum));
	set(gca,'MapCenter',[40.793695059681355 -77.864213807810174],'ZoomLevel',20);

    startingXY = [
        40.79385 -77.8646
        40.79375 -77.8643
        40.79355 -77.864
        ];

    % startingXY = [];

	pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),'onesidedsegment');

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);

	%% DEMO case: patch inputType with geoplot
	figNum = 10014;
	titleString = sprintf('DEMO case: patch inputType with geoplot');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	fcn_plotRoad_plotLL([],[],(figNum));
	set(gca,'MapCenter',[40.793695059681355 -77.864213807810174],'ZoomLevel',20);

	startingXY = [
		40.79385 -77.8646
		40.79375 -77.8643
		40.79355 -77.864
		];

	pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),'patch');

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);

	%% DEMO case: testing with geoplot with previous data
	figNum = 10015;
	titleString = sprintf('DEMO case: testing with geoplot with previous data');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	LLAdata = [
		40.380301927069773 -79.884128796856004
		40.378814453783740 -79.886003667041678
		40.378669382578792 -79.886219585568057
		40.378433386792231 -79.886604483810743
		40.378353699381059 -79.886780169071329
		40.378136091096778 -79.887313930397440
		40.377928699370855 -79.887838973249472
		40.377836751959194 -79.888072325433768
		40.377773410098470 -79.888193024839410
		40.377716198258547 -79.888294948781976
		40.377520043009973 -79.888603402818688
		40.377489393700806 -79.888643635953898
		40.377448524718410 -79.888706667865804
		40.376353312922461 -79.887279732669882
		40.376189846948471 -79.886737926448873
		40.377142030673902 -79.885364635433248
		40.376524951424727 -79.884527767603231
		40.377505743164747 -79.883186643311959
		40.378204549077431 -79.883926938612660
		40.379258892424218 -79.883980584788716
		40.380010826978442 -79.883723056518534
		40.380301927069773 -79.884128796856004];

	plotFormat.Marker = 'none';
	plotFormat.MarkerSize = 10;
	plotFormat.LineStyle = '-';
	plotFormat.LineWidth = 3;
	plotFormat.Color = [1 0 0];


	fcn_plotRoad_plotLL([],[],figNum);
	set(gca,'MapCenter',[40.378155494697360 -79.884093253372299],'ZoomLevel',17);

	startingXY = LLAdata;
	pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum));

	% sgtitle(titleString, 'Interpreter','none');

	% Check variable types
	assert(isnumeric(pathXY));

	% Check variable sizes
	assert(size(pathXY,1)>=1);
	assert(size(pathXY,2)==2);

	% Check variable values
	% User defined
	% 
	% % Make sure plot opened up
	% assert(isequal(get(gcf,'Number'),figNum));

	%% DEMO case: patch inputType with geoplot with previous data
	figNum = 10016;
	titleString = sprintf('DEMO case: patch inputType with geoplot with previous data');
	fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
	figure(figNum); clf;

	fcn_plotRoad_plotLL([],[],(figNum));
	set(gca,'MapCenter',[40.793695059681355 -77.864213807810174],'ZoomLevel',20);

	startingXY = [
		40.79385 -77.8646
		40.79375 -77.8643
		40.79355 -77.864
		];

	plotFormat.MarkerSize = 50;
	plotFormat.Color = [1 0.5 0.5];
	plotFormat.Marker = '.';
	plotFormat.LineStyle = 'none';

	fcn_plotRoad_plotLL(startingXY,plotFormat,(figNum));

	pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),'patch');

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
% Test figures start with 2

close all;
fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% TEST case: invalid inputType throws error
figNum = 20002;
titleString = sprintf('TEST case: invalid inputType throws error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

startingXY = [];

try
	fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),'invalid_input_type');
	error('Test failed: invalid inputType did not throw an error.');
catch ME
	assert(contains(ME.message,'inputType must be one of'));
end
close(figNum);

%% TEST case: path from clicks, with a right-click gap
figNum = 20011;
titleString = sprintf('TEST case: path from clicks, with a right-click gap');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

actions = {'click',[2 2]; 'click',[5 3]; 'rightclick',[5 5]; 'click',[7 7]};
pathXY = fcn_INTERNAL_runWithActions(figNum, [], 'path', actions);

% Check variable types, sizes and values
assert(isnumeric(pathXY));
assert(isequal(size(pathXY),[4 2]));
assert(all(isnan(pathXY(3,:))));
assert(max(abs(pathXY([1 2 4],:)-[2 2; 5 3; 7 7]),[],'all')<0.05);

% The figure had no plot before, so it is closed at the end
assert(~ishandle(figNum));

%% TEST case: points from clicks
figNum = 20012;
titleString = sprintf('TEST case: points from clicks');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

actions = {'click',[2 2]; 'click',[5 3]};
pathXY = fcn_INTERNAL_runWithActions(figNum, [], 'points', actions);

% Check variable sizes and values
assert(isequal(size(pathXY),[2 2]));
assert(max(abs(pathXY-[2 2; 5 3]),[],'all')<0.05);

%% TEST case: patch from clicks
figNum = 20013;
titleString = sprintf('TEST case: patch from clicks');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

actions = {'click',[2 2]; 'click',[5 3]; 'click',[4 8]};
pathXY = fcn_INTERNAL_runWithActions(figNum, [], 'patch', actions);

% Check variable sizes and values
assert(isequal(size(pathXY),[3 2]));
assert(max(abs(pathXY-[2 2; 5 3; 4 8]),[],'all')<0.05);

%% TEST case: directedpath from clicks
figNum = 20014;
titleString = sprintf('TEST case: directedpath from clicks');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

actions = {'click',[2 2]; 'click',[5 3]; 'click',[4 8]};
pathXY = fcn_INTERNAL_runWithActions(figNum, [], 'directedpath', actions);

% Check variable sizes and values
assert(isequal(size(pathXY),[3 2]));
assert(max(abs(pathXY-[2 2; 5 3; 4 8]),[],'all')<0.05);

%% TEST case: onesidedsegment from clicks, third click moves the second point
figNum = 20015;
titleString = sprintf('TEST case: onesidedsegment from clicks, third click moves the second point');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

actions = {'click',[1 1]; 'click',[5 1]; 'click',[8 8]};
pathXY = fcn_INTERNAL_runWithActions(figNum, [], 'onesidedsegment', actions);

% Check variable sizes and values
assert(isequal(size(pathXY),[2 2]));
assert(max(abs(pathXY-[1 1; 8 8]),[],'all')<0.05);

%% TEST case: keys remove, insert and delete points
figNum = 20016;
titleString = sprintf('TEST case: keys remove, insert and delete points');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

startingXY = [1 1; 9 1; 9 9];
actions = {...
	'hyphen',[5 5]; ... % Removes the last point, [9 9]
	'i',[5 1.5]; ...    % Inserts a point between the two that are left
	'd',[9 1.2]};       % Deletes the closest point, [9 1]
pathXY = fcn_INTERNAL_runWithActions(figNum, startingXY, 'path', actions);

% Check variable sizes and values
assert(isequal(size(pathXY),[2 2]));
assert(max(abs(pathXY-[1 1; 5 1.5]),[],'all')<0.05);

%% TEST case: path from clicks on a map
figNum = 20017;
titleString = sprintf('TEST case: path from clicks on a map');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

actions = {'click',[40.793 -77.866]; 'click',[40.797 -77.864]};
pathXY = fcn_INTERNAL_runWithActions(figNum, [], 'path', actions);

% Check variable sizes and values: rows are [Latitude Longitude]
assert(isequal(size(pathXY),[2 2]));
assert(max(abs(pathXY-[40.793 -77.866; 40.797 -77.864]),[],'all')<0.0002);

%% TEST case: starting points come back unchanged when nothing is clicked
figNum = 20018;
titleString = sprintf('TEST case: starting points come back unchanged when nothing is clicked');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

startingXY = [1 1; 4 2; nan nan; 6 6; 8 7];
inputTypes = {'path','points','patch','directedpath','onesidedsegment'};
for ith_type = 1:length(inputTypes)
	pathXY = fcn_INTERNAL_runWithActions(figNum, startingXY, inputTypes{ith_type}, cell(0,2));
	assert(isequaln(pathXY,startingXY));
end

%% TEST case: a returned box can be given back as starting points
figNum = 20019;
titleString = sprintf('TEST case: a returned box can be given back as starting points');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The HandTrace repo stores the box and gives it back the next time. It may
% also have boxes stored as two corners, from before 2026_12_24.
boxXY = [2 3; 6 3; 6 8; 2 8; 2 3];
pathXY = fcn_INTERNAL_runWithActions(figNum, boxXY, 'aabb', cell(0,2));
assert(isequal(pathXY,boxXY));
pathXY = fcn_INTERNAL_runWithActions(figNum, [6 3; 2 8], 'aabb', cell(0,2));
assert(isequal(pathXY,boxXY));

% Both also draw the same box
figure(figNum); clf;
hPoints = fcn_GetUserInputPath_updateDrawing(boxXY, ('aabb'), ([]), (figNum));
assert(isequal([hPoints.XData(:) hPoints.YData(:)],boxXY));
hPoints = fcn_GetUserInputPath_updateDrawing([6 3; 2 8], ('aabb'), ([]), (figNum));
assert(isequal([hPoints.XData(:) hPoints.YData(:)],boxXY));

%% TEST case: insert key puts a point in the nearest of several subpaths
figNum = 20020;
titleString = sprintf('TEST case: insert key puts a point in the nearest of several subpaths');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

startingXY = [1 1; 4 1; nan nan; 1 8; 5 8; 9 8];
pathXY = fcn_INTERNAL_runWithActions(figNum, startingXY, 'path', {'i',[7 7.5]});

% Check variable sizes and values: the new point is between rows 5 and 6
assert(isequal(size(pathXY),[7 2]));
assert(isequaln(pathXY([1:5 7],:),startingXY));
assert(max(abs(pathXY(6,:)-[7 7.5]))<0.05);

%% TEST case: dragging a point moves it
figNum = 20021;
titleString = sprintf('TEST case: dragging a point moves it');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

startingXY = [1 1; 5 5; 9 1];
pathXY = fcn_INTERNAL_runWithActions(figNum, startingXY, 'path', {'drag',[5 5 6 8]});

% Check variable sizes and values: only the second point has moved
assert(isequal(size(pathXY),[3 2]));
assert(isequal(pathXY([1 3],:),startingXY([1 3],:)));
assert(max(abs(pathXY(2,:)-[6 8]))<0.05);

%% TEST case: the recorded clicks of the demos still give the recorded points
figNum = 20022;
titleString = sprintf('TEST case: the recorded clicks of the demos still give the recorded points');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The demos in DemoScripts draw these recordings (see Data/README_DATA.md)
dataFolder = fullfile(fileparts(fileparts(which('fcn_GetUserInputPath_getUserInputPath'))),'Data');
recorded = load(fullfile(dataFolder,'demoRecordings_GetUserInputPath.mat'));
allRecordings = [recorded.inputTypeRecordings(:); recorded.editRecordings(:)];
for ith_recording = 1:length(allRecordings)
	thisRecording = allRecordings(ith_recording);
	pathXY = fcn_INTERNAL_runWithActions(figNum, thisRecording.StartingXY, thisRecording.InputType, thisRecording.Actions);
	assert(isequal(isnan(pathXY),isnan(thisRecording.PathXY)));
	assert(max(abs(pathXY-thisRecording.PathXY),[],'all','omitnan')<0.05);
end

%% TEST cases that need a person to click
% Commented out since automatic testing will not work with manual inputs
if 1==0

    %% TEST case: testing with geoplot in patch mode
    figNum = 20004;
    titleString = sprintf('TEST case: geoplot in patch mode');
    fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
    figure(figNum); clf;

    fcn_plotRoad_plotLL([],[],(figNum));
    set(gca,'MapCenter',[40.793695059681355 -77.864213807810174],'ZoomLevel',20);


    startingXY = [
        40.79385 -77.8646
        40.79375 -77.8643
        40.79355 -77.864
        nan nan
        40.79382 -77.8645
        40.79381 -77.8643
        40.79385 -77.8641

        ];


    pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),'patch');

    % sgtitle(titleString, 'Interpreter','none');

    % Check variable types
    assert(isnumeric(pathXY));

    % Check variable sizes
    assert(size(pathXY,1)>=1);
    assert(size(pathXY,2)==2);

    % Check variable values
    % User defined

    % % Make sure plot opened up
    % assert(isequal(get(gcf,'Number'),figNum));

    %% TEST case: testing with normal plot in aabb mode
    figNum = 20005;
    titleString = sprintf('TEST case: normal plot in aabb mode');
    fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
    figure(figNum); clf;

    startingXY = [];
    pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),'aabb');

    % sgtitle(titleString, 'Interpreter','none');

    % Check variable types
    assert(isnumeric(pathXY));

    % Check variable sizes
    assert(size(pathXY,1)>=1);
    assert(size(pathXY,2)==2);

    % Check variable values
    % User defined

    % % Make sure plot opened up
    % assert(isequal(get(gcf,'Number'),figNum));

    %% TEST case: testing with geoplot in aabb mode
    figNum = 20006;
    titleString = sprintf('TEST case: geoplot in aabb mode');
    fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
    figure(figNum); clf;

    fcn_plotRoad_plotLL([],[],(figNum));
    set(gca,'MapCenter',[40.793695059681355 -77.864213807810174],'ZoomLevel',20);

    startingXY = [];
    pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),'aabb');

    % sgtitle(titleString, 'Interpreter','none');

    % Check variable types
    assert(isnumeric(pathXY));

    % Check variable sizes
    assert(size(pathXY,1)>=1);
    assert(size(pathXY,2)==2);

    % Check variable values
    % User defined

    % % Make sure plot opened up
    % assert(isequal(get(gcf,'Number'),figNum));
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

% %% Basic example - NO FIGURE
% figNum = 80001;
% fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
% figure(figNum); close(figNum);
%
% dataSetNumber = 9;
%
% % Load some test data
% tempXYdata = fcn_INTERNAL_loadExampleData(dataSetNumber);
%
% start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
% end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
% excursion_definition = []; % empty
%
% [cell_array_of_lap_indices, ...
%     cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
%     fcn_Laps_breakDataIntoLapIndices(...
%     tempXYdata,...
%     start_definition,...
%     end_definition,...
%     excursion_definition,...
%     ([]));
%
% % Check variable types
% assert(iscell(cell_array_of_lap_indices));
% assert(iscell(cell_array_of_entry_indices));
% assert(iscell(cell_array_of_exit_indices));
%
% % Check variable sizes
% Nlaps = 3;
% assert(isequal(Nlaps,length(cell_array_of_lap_indices)));
% assert(isequal(Nlaps,length(cell_array_of_entry_indices)));
% assert(isequal(Nlaps,length(cell_array_of_exit_indices)));
%
% % Check variable values
% % Are the laps starting at expected points?
% assert(isequal(2,min(cell_array_of_lap_indices{1})));
% assert(isequal(102,min(cell_array_of_lap_indices{2})));
% assert(isequal(215,min(cell_array_of_lap_indices{3})));
%
% % Are the laps ending at expected points?
% assert(isequal(88,max(cell_array_of_lap_indices{1})));
% assert(isequal(199,max(cell_array_of_lap_indices{2})));
% assert(isequal(293,max(cell_array_of_lap_indices{3})));
%
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
%
%
% %% Basic fast mode - NO FIGURE, FAST MODE
% figNum = 80002;
% fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
% figure(figNum); close(figNum);
%
% dataSetNumber = 9;
%
% % Load some test data
% tempXYdata = fcn_INTERNAL_loadExampleData(dataSetNumber);
%
% start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
% end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
% excursion_definition = []; % empty
%
% [cell_array_of_lap_indices, ...
%     cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
%     fcn_Laps_breakDataIntoLapIndices(...
%     tempXYdata,...
%     start_definition,...
%     end_definition,...
%     excursion_definition,...
%     (-1));
%
% % Check variable types
% assert(iscell(cell_array_of_lap_indices));
% assert(iscell(cell_array_of_entry_indices));
% assert(iscell(cell_array_of_exit_indices));
%
% % Check variable sizes
% Nlaps = 3;
% assert(isequal(Nlaps,length(cell_array_of_lap_indices)));
% assert(isequal(Nlaps,length(cell_array_of_entry_indices)));
% assert(isequal(Nlaps,length(cell_array_of_exit_indices)));
%
% % Check variable values
% % Are the laps starting at expected points?
% assert(isequal(2,min(cell_array_of_lap_indices{1})));
% assert(isequal(102,min(cell_array_of_lap_indices{2})));
% assert(isequal(215,min(cell_array_of_lap_indices{3})));
%
% % Are the laps ending at expected points?
% assert(isequal(88,max(cell_array_of_lap_indices{1})));
% assert(isequal(199,max(cell_array_of_lap_indices{2})));
% assert(isequal(293,max(cell_array_of_lap_indices{3})));
%
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
%
%
% %% Compare speeds of pre-calculation versus post-calculation versus a fast variant
% figNum = 80003;
% fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
% figure(figNum);
% close(figNum);
%
% dataSetNumber = 9;
%
% % Load some test data
% tempXYdata = fcn_INTERNAL_loadExampleData(dataSetNumber);
%
% start_definition = [10 3 0 0]; % Radius 10, 3 points must pass near [0,0]
% end_definition = [30 3 0 -60]; % Radius 30, 3 points must pass near [0,-60]
% excursion_definition = []; % empty
%
%
% Niterations = 50;
%
% % Do calculation without pre-calculation
% tic;
% for ith_test = 1:Niterations
%     % Call the function
%     [cell_array_of_lap_indices, ...
%         cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
%         fcn_Laps_breakDataIntoLapIndices(...
%         tempXYdata,...
%         start_definition,...
%         end_definition,...
%         excursion_definition,...
%         ([]));
% end
% slow_method = toc;
%
% % Do calculation with pre-calculation, FAST_MODE on
% tic;
% for ith_test = 1:Niterations
%     % Call the function
%     [cell_array_of_lap_indices, ...
%         cell_array_of_entry_indices, cell_array_of_exit_indices] = ...
%         fcn_Laps_breakDataIntoLapIndices(...
%         tempXYdata,...
%         start_definition,...
%         end_definition,...
%         excursion_definition,...
%         (-1));
% end
% fast_method = toc;
%
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
%
% % Plot results as bar chart
% figure(373737);
% clf;
% hold on;
%
% X = categorical({'Normal mode','Fast mode'});
% X = reordercats(X,{'Normal mode','Fast mode'}); % Forces bars to appear in this exact order, not alphabetized
% Y = [slow_method fast_method ]*1000/Niterations;
% bar(X,Y)
% ylabel('Execution time (Milliseconds)')
%
%
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));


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

%% BUG case: aabb returned the two clicked corners instead of the box
figNum = 90001;
titleString = sprintf('BUG case: aabb returned the two clicked corners instead of the box');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

actions = {'click',[7 2]; 'click',[3 6]};
[pathXY, closedAreaXY] = fcn_INTERNAL_runWithActions(figNum, [], 'aabb', actions);

% Check variable sizes and values: a closed box, five points
assert(isequal(size(pathXY),[5 2]));
assert(max(abs(pathXY-[3 2; 7 2; 7 6; 3 6; 3 2]),[],'all')<0.05);
assert(isequal(closedAreaXY,pathXY(1:4,:)));

%% BUG case: aabb with starting points was no longer a box after a click
figNum = 90002;
titleString = sprintf('BUG case: aabb with starting points was no longer a box after a click');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% The click moves the second corner, from [4 4] to [8 9]
startingXY = [2 2; 4 4];
pathXY = fcn_INTERNAL_runWithActions(figNum, startingXY, 'aabb', {'click',[8 9]});

% Check variable sizes and values: a closed box, five points
assert(isequal(size(pathXY),[5 2]));
assert(max(abs(pathXY-[2 2; 8 2; 8 9; 2 9; 2 2]),[],'all')<0.05);

%% BUG case: error when the figure already had a legend
figNum = 90003;
titleString = sprintf('BUG case: error when the figure already had a legend');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Make a figure with two lines and a legend that shows only one of them
fig_handle = figure(figNum); clf;
ax = axes(fig_handle);
hold(ax,'on');
plot(ax,[0 10],[0 10],'b-','DisplayName','not in the legend');
hLine = plot(ax,[0 10],[10 0],'k-','DisplayName','earlier line');
legend(ax,hLine,'Location','southwest');
NfiguresBefore = length(findall(groot,'Type','figure'));

pathXY = fcn_INTERNAL_runWithActions(figNum, [], 'path', {'click',[2 5]; 'click',[5 3]});

% Check variable values
assert(max(abs(pathXY-[2 5; 5 3]),[],'all')<0.05);

% The figure is still there, with its own lines and its own legend
assert(ishandle(figNum));
assert(isequal(length(findall(ax,'Type','line')),2));
assert(isequal(ax.Legend.String,{'earlier line'}));
assert(strcmp(ax.Legend.Location,'southwest'));

% No extra figure was left behind
assert(isequal(length(findall(groot,'Type','figure')),NfiguresBefore));
close(figNum);

%% BUG case: title and subtitle of an existing plot were lost
figNum = 90004;
titleString = sprintf('BUG case: title and subtitle of an existing plot were lost');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

fig_handle = figure(figNum); clf;
ax = axes(fig_handle);
plot(ax,[0 10],[0 10],'b-');
title(ax,'my title');
subtitle(ax,'my subtitle');

fcn_INTERNAL_runWithActions(figNum, [], 'path', {'click',[2 5]});

% The figure has its own title and subtitle again
assert(strcmp(ax.Title.String,'my title'));
assert(strcmp(ax.Subtitle.String,'my subtitle'));
close(figNum);

%% BUG case: wrong location when another figure is the current one
figNum = 90005;
titleString = sprintf('BUG case: wrong location when another figure is the current one');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);

% Another figure, with other limits, becomes the current one during clicking
otherFigure = figure(90015); clf;
otherAxes = axes(otherFigure);
xlim(otherAxes,[0 1]);
ylim(otherAxes,[0 1]);

actions = {'otherFigure',[5 5]; 'click',[2 2]; 'click',[8 2]; 'i',[5 3]; 'drag',[8 2 8 6]};
pathXY = fcn_INTERNAL_runWithActions(figNum, [], 'path', actions);
assert(isequal(size(pathXY),[3 2]));
assert(max(abs(pathXY-[2 2; 5 3; 8 6]),[],'all')<0.05);

% The same on a map
actions = {'otherFigure',[40.795 -77.865]; 'click',[40.793 -77.866]; 'click',[40.797 -77.864]};
pathXY = fcn_INTERNAL_runWithActions(figNum, [], 'path', actions);
assert(isequal(size(pathXY),[2 2]));
assert(max(abs(pathXY-[40.793 -77.866; 40.797 -77.864]),[],'all')<0.0002);

% Nothing was drawn or changed in the other figure
assert(isempty(otherAxes.Children));
assert(isequal([otherAxes.XLim otherAxes.YLim],[0 1 0 1]));
close(otherFigure);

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

%% fcn_INTERNAL_runWithActions
function [pathXY, closedAreaXY] = fcn_INTERNAL_runWithActions(figNum, startingXY, inputType, actions)
% Runs the function while a timer clicks and presses keys, as a person would
%
% actions is an Nx2 cell array, one action per row. The first column is
% 'click', 'rightclick', 'drag' or the name of a key. The second column is
% where the mouse is: [X Y], or [Latitude Longitude] on a map. For 'drag' it
% is [X Y X Y], from where to where.

% Make axes to click in, unless the figure is there already. Locations with
% a negative second value are on a map.
if ~ishandle(figNum)
	fig_handle = figure(figNum);
	if ~isempty(actions) && actions{1,2}(2)<0
		ax = geoaxes(fig_handle,'Basemap','none');
		geolimits(ax,[40.79 40.80],[-77.87 -77.86]);
	else
		ax = axes(fig_handle);
		xlim(ax,[0 10]);
		ylim(ax,[0 10]);
	end
	drawnow;
end

actionTimer = timer('ExecutionMode','fixedSpacing','StartDelay',0.5,'Period',0.5, ...
	'UserData',struct('Nticks',0,'message',''), ...
	'TimerFcn',@(thisTimer,~) fcn_INTERNAL_doActions(thisTimer, figNum, actions));
cleanupTimer = onCleanup(@() fcn_INTERNAL_removeTimer(actionTimer)); %#ok<NASGU>
start(actionTimer);

[pathXY, closedAreaXY] = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),(inputType));

if ~isempty(actionTimer.UserData.message)
	error('An action failed: %s',actionTimer.UserData.message);
end
end % Ends fcn_INTERNAL_runWithActions

%% fcn_INTERNAL_doActions
function fcn_INTERNAL_doActions(thisTimer, figNum, actions)
% Called by the timer. Does all the actions once the function is waiting,
% then ends the wait. It keeps ending the wait until the function returns, so
% that a test cannot hang.
fig_handle = findall(groot,'Type','figure','Number',figNum);
if isempty(fig_handle) || isempty(fig_handle.WindowButtonDownFcn)
	return; % The function is not ready yet, or is done
end

data = thisTimer.UserData;
data.Nticks = data.Nticks+1;
thisTimer.UserData = data;

if data.Nticks==2
	try
		for ith_action = 1:size(actions,1)
			thisAction = actions{ith_action,1};
			location = actions{ith_action,2};
			fcn_INTERNAL_moveMouse(fig_handle, location(1:2));
			switch thisAction
				case 'otherFigure'
					% Makes figure 90015 the current one, without a click
					set(groot,'CurrentFigure',findall(groot,'Type','figure','Number',90015));
				case 'drag'
					fig_handle.SelectionType = 'normal';
					feval(fig_handle.WindowButtonDownFcn, fig_handle, []);
					fcn_INTERNAL_moveMouse(fig_handle, location(3:4));
					feval(fig_handle.WindowButtonMotionFcn, fig_handle, []);
					feval(fig_handle.WindowButtonUpFcn, fig_handle, []);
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
	catch ME
		data.message = ME.message;
		thisTimer.UserData = data;
	end
end

if data.Nticks>=2
	uiresume(fig_handle);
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
