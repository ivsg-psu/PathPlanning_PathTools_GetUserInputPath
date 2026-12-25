function [pathXY, closedAreaXY] = fcn_GetUserInputPath_getUserInputPath(varargin)
% fcn_GetUserInputPath_getUserInputPath
%
% A function for the user to click on the figure to generate XY user input
% until the user hits the "return" key. The function supports different
% drawing/input styles through the optional inputType argument:
%
%   'path'   - default behavior. The user-selected points are displayed as
%              connected line segments.
%
%   'points' - the user-selected points are displayed as individual points
%              without connecting line segments.
%
%   'patch'  - the user-selected points are displayed as a closed patch.
%              When at least 3 valid points are available, the patch is
%              drawn by connecting the selected points in order. If fewer
%              than 3 valid points are available, the input is displayed
%              like a path so the user can still see the selected points.
%
%   'aabb'   - the user selects two opposite corners, and the function
%              returns the axis-aligned bounding box defined by those points.
%              This mode is intended to define one AABB per function call.
%              If additional points are selected, the second corner is
%              updated rather than creating multiple boxes.
%
%   'directedpath' - the user-selected points are displayed as a directed
%                    path using arrows between consecutive points. This mode
%                    supports both normal XY axes and GeographicAxes.
%
%   'onesidedsegment' - the user selects pairs of points defining one-sided
%                       segments. A small perpendicular arrow is drawn to
%                       indicate the positive/visible side of each segment.
%                       The positive side is the left side when moving from
%                       the start point to the end point. Multiple segments
%                       can be separated using right-click [nan nan] rows.
%
% Navigation keys:
% 
% If the user right-clicks, the function inserts a [nan nan] row, which
% effectively creates a gap in the plotted path. 
% 
%   * If the user hits the "minus" or hyphen key, it removes the most recent
%     point.
%
% As an optional input, the function can start with a startingXY Nx2 or Nx3
% point list, plotting this first.
%
% FORMAT:
%
%      pathXY = fcn_GetUserInputPath_getUserInputPath((startingXY),(figNum),(inputType))
%
%
% INPUTS:
%
%      (OPTIONAL INPUTS)
%
%      startingXY - initial XY points to use.
%
%      figNum - the number of the figure to click in. If empty or not given,
%      a new figure is made. A figure is always needed, so -1 (no figure)
%      cannot be used here.
%
%      inputType - string specifying the drawing/input style. Options are:
%                  'path'   - default. Displays selected points as connected
%                             line segments.
%                  'points' - displays selected points only, without
%                             connecting line segments.
%                  'patch'  - displays selected points as a closed patch.
%                             Patches are filled when at least 3 valid
%                             points are available.
%                  'aabb'   - displays an axis-aligned bounding box using
%                             two selected opposite corners. This mode
%                             defines one AABB per function call.
%
%                  'directedpath' - displays selected points as a directed
%                                   path using arrows between consecutive
%                                   points.
%                  'onesidedsegment' - displays two-point segments with a
%                                      perpendicular arrow indicating the
%                                      positive/visible side. The positive
%                                      side is the left side when moving
%                                      from start point to end point.
%
% OUTPUTS:
%      pathXY: matrix (Nx2) representing the X and Y points that the user
%      clicked on the map. On a map, the columns are latitude and longitude.
%      In aabb mode: the closed box, a 5x2 matrix whose last point repeats the
%      first one. If fewer than two corners were selected, only those.
%
%      closedAreaXY: legacy output retained for backward compatibility.
%      In aabb mode: the four corners of the box. Otherwise empty.
%
%  EXAMPLES:
%
%      % BASIC example using default path mode
%      pathXY = fcn_GetUserInputPath_getUserInputPath
%
%      % Example using path mode explicitly
%      pathXY = fcn_GetUserInputPath_getUserInputPath([], figNum, 'path')
%
%      % Example using points mode
%      pathXY = fcn_GetUserInputPath_getUserInputPath([], figNum, 'points')
%
%      % Example using patch mode
%      pathXY = fcn_GetUserInputPath_getUserInputPath([], figNum, 'patch')
%
%      % Example using aabb mode
%      pathXY = fcn_GetUserInputPath_getUserInputPath([], figNum, 'aabb')
%
%      % Example using directedpath mode
%      pathXY = fcn_GetUserInputPath_getUserInputPath([], figNum, 'directedpath')
%
%      % Example using onesidedsegment mode
%      pathXY = fcn_GetUserInputPath_getUserInputPath([], figNum, 'onesidedsegment')
%
% See the script: script_test_fcn_GetUserInputPath_getUserInputPath
% for a full test suite.
%
% This function was written on 2020_10_15 by S. Brennan
% This function was edited on 2026_05_15 by Jaime Rodriguez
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
% 2026_03_06 by Sean Brennan, sbrennan@psu.edu
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Updated to support point deletion
%   % * Updated to support point insertion
%   % * Updated to support click-to-drag of points
%   % * Updated to support cling on legend to exit
%   % * Forces close of the figure upon completion
%
% 2026_05_15 by Jaime Rodriguez
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Added inputType optional argument to support multiple drawing modes:
%   %   'path', 'points', and 'patch'.
%   % * Preserved 'path' as the default behavior, where user-selected points
%   %   are displayed as connected line segments.
%   % * Added 'points' mode, where user-selected points are displayed as
%   %   individual markers without connecting line segments.
%   % * Updated patch display behavior so that, when fewer than 3 valid
%   %   points are available, the selected points are displayed like a path
%   %   instead of an empty patch.
%   % * Added fcn_INTERNAL_splitPathByNaNs helper function to split user input
%   %   paths into subpaths separated by [nan nan] rows.
%   % * Added updateDrawing internal function to centralize display updates
%   %   across path, points, and patch modes.
%   % * Added manual axis-limit mode after creating the drawing object to help
%   %   prevent MATLAB from auto-zooming when points are added.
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
% - In script_test_fcn_GetUserInputPath_getUserInputPath
%   % * The 'i' input fixed
%   % * DeleteD 10008 example
%   % * The aabb mode seems to only allow one AABB to be entered. This is
%   fine and makes sense, see for example test 20005, but seems like we
%   should document this in the header comments--SOLVED
%
% 2026_05_27 by Jaime Rodriguez
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Added 'directedpath' and 'onesidedsegment' inputTypes.
%   % * Added arrow-based visualization for both normal XY axes and
%   %   GeographicAxes.
%   % * Added support for multiple one-sided segments separated by [NaN NaN]
%   %   rows.
%   % * Updated GeographicAxes point-dragging behavior so moved points remain
%   %   at the user-selected map location.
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
% 2026_06_27 by Sean Brennan, sbrennan@psu.edu
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Fixed zoom in and zoom out bug in geoplotting where clicking on the
%   %   % zoom added a point and put the plot in "pan" mode
%   % * Added test to see if plots already exist in the current figure.
%   %   % If so, it does not close the figure but deletes the current plot
%   %   % handles, thus allowing the user to draw on top of existing plot
%
% (new release)
%
% 2026_07_03 by Sean Brennan, sbrennan@psu.edu
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Fixed bug where function handle calls being overwritten when
%   %   % function is called from another function with handles.
%
% 2026_07_08 by Sean Brennan, sbrennan@psu.edu
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Minor edits to header comments
%   % * Now saves Window function calls at start, restores them at end
%   % * Now saves legend at start, restores it at end
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Fixed bug where aabb mode returned the two clicked corners. Now
%   %   % returns the closed box, five points, as the header says.
%   % * Fixed error when the figure already had a legend. The legend is now
%   %   % made again at the end, and no hidden figure is left behind.
%   % * Fixed bug where a figure with an existing plot lost its title
%   % * Corrected the header for figNum, pathXY and closedAreaXY
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_GetUserInputPath_getUserInputPath
%   % * Replaced fcn_DebugTools_breakArrayByNans with an internal function,
%   %   % so that DebugTools is not needed
%   % * Fixed bug where a click could land in the wrong place, or be lost,
%   %   % when another figure was the current one: the mouse position and
%   %   % the limits were read from gca. Now always from the axes clicked in.

% TO-DO:
% - 2026_02_12 by Sean Brennan, sbrennan@psu.edu
%   % - Add to-do items here


%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the figNum variable input
% argument (varargin) is given a number of -1, which is not a valid figure
% number.
MAX_NARGIN = 3; % The largest Number of argument inputs to the function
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
		narginchk(0,MAX_NARGIN);

		% validateattributes(L,{'numeric'},{'scalar','positive'});
		% validateattributes(W,{'numeric'},{'scalar','positive'});


	end
end
% Does the user want to specify the startingXY?
pathXY = [];  % Default case
closedAreaXY = []; % Stores the closed area generated from path mode

if 1 <= nargin
	temp = varargin{1};
	if ~isempty(temp)
		pathXY = temp;
	end
end

% Does user want to specify the figure number?
figNum = [];
flag_do_plots = 1; % Default is to show plots
if 2 <= nargin
	temp = varargin{2};
	if ~isempty(temp)
		figNum = temp;
		flag_do_plots = 1;
	end
end

if isempty(figNum)
	temp = figure;
	figNum = get(temp,'Number');
end

% Does the user want to specify the input type?
% Options:
%   'path'   - default, connected line segments
%   'points' - points only, no lines
%   'patch'  - closed polygon/patch
%   'aabb'   - axis aligned bounding box from two selected cornerss
%   'directedpath'   - connected line segments with arrows
%   'onesidedsegment' - displays a two-point segment with a perpendicular
%                       arrow indicating the positive/visible side.

inputType = 'path'; % default
if 3 <= nargin
	temp = varargin{3};
	if ~isempty(temp)
		inputType = lower(temp);
	end
end

validInputTypes = {'path','points','patch','aabb','directedpath','onesidedsegment'};
if ~any(strcmp(inputType,validInputTypes))
	error('inputType must be one of: path, points, patch, aabb, directedpath, or onesidedsegment');
end

%% Solve for the circle
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%




% Controls whether path subpaths are visually closed by connecting
% nearest free endpoints. This does not modify pathXY.

h_fig = figure(figNum);

% For debugging
warning('backtrace','on');

ax = get(h_fig,'CurrentAxes');
if isempty(ax)
	ax = axes('Parent',h_fig);
end

% Check for children
flag_priorDataWasPlotted = 0; % No prior data exists
temp = get(ax,'Children');
if ~isempty(temp)
    flag_priorDataWasPlotted = true;
end

if flag_priorDataWasPlotted
	% Save the legend, since the legend made here replaces it
	savedLegend = fcn_INTERNAL_saveLegend(ax);

	% Save the title and subtitle, since instructions are shown there
	savedTitle    = ax.Title.String;
	savedSubtitle = ax.Subtitle.String;

	copiedWindowButtonDownFcn = get(h_fig,'WindowButtonDownFcn');
    copiedWindowKeyPressFcn = get(h_fig,'WindowKeyPressFcn'); 
	copiedWindowButtonMotionFcn = get(h_fig,'WindowButtonMotionFcn'); 
	copiedWindowButtonUpFcn = get(h_fig,'WindowButtonUpFcn'); 

    
end


flag_isGeoPlot = isa(ax,'matlab.graphics.axis.GeographicAxes');

hold(ax, 'on')

% Store state in figure appdata
s = struct( ...
	'active',false, ...
	'startPoint',[0 0], ...
	'startXLim',[0 0], ...
	'startYLim',[0 0], ...
	'button',[], ...
	'legendClicked',false, ...
	'MoveIndex',[], ...
	'hasDragged',false, ...
	'ignoreNextButtonUp',false);
setappdata(figNum,'HoldPanState',s);

if isempty(pathXY)
	pathXY = [nan nan];
end


% Create the hPoints handle for the input
switch inputType
	case 'path'
		if flag_isGeoPlot
			hPoints = geoplot(ax, pathXY(:,1), pathXY(:,2), ...
				'r.-', ...
				'MarkerFaceColor','r', ...
				'DisplayName','User selected path');
		else
			hPoints = plot(ax, pathXY(:,1), pathXY(:,2), ...
				'r.-', ...
				'MarkerFaceColor','r', ...
				'DisplayName','User selected path');
		end

	case 'points'
		if flag_isGeoPlot
			hPoints = geoplot(ax, pathXY(:,1), pathXY(:,2), ...
				'r.', ...
				'MarkerSize',20, ...
				'DisplayName','User selected points');
		else
			hPoints = plot(ax, pathXY(:,1), pathXY(:,2), ...
				'r.', ...
				'MarkerSize',20, ...
				'DisplayName','User selected points');
		end

	case 'patch'
		if flag_isGeoPlot
			hPoints = geoplot(ax, pathXY(:,1), pathXY(:,2), ...
				'r.-', ...
				'MarkerFaceColor','r', ...
				'DisplayName','User selected patch');
		else
			hPoints = plot(ax, pathXY(:,1), pathXY(:,2), ...
				'r.-', ...
				'MarkerFaceColor','r', ...
				'DisplayName','User selected patch');
		end

	case 'aabb'
		if flag_isGeoPlot
			hPoints = geoplot(ax, pathXY(:,1), pathXY(:,2), ...
				'r.-', ...
				'MarkerFaceColor','r', ...
				'DisplayName','User selected aabb');
		else
			hPoints = plot(ax, pathXY(:,1), pathXY(:,2), ...
				'r.-', ...
				'MarkerFaceColor','r', ...
				'DisplayName','User selected aabb');
		end

	case 'directedpath'
		if flag_isGeoPlot
			hPoints = geoplot(ax, pathXY(:,1), pathXY(:,2), ...
				'r.', ...
				'MarkerFaceColor','r', ...
				'DisplayName','User selected directed path');
		else
			hPoints = plot(ax, pathXY(:,1), pathXY(:,2), ...
				'r.', ...
				'MarkerFaceColor','r', ...
				'DisplayName','User selected directed path');
		end

	case 'onesidedsegment'
		if flag_isGeoPlot
			hPoints = geoplot(ax, pathXY(:,1), pathXY(:,2), ...
				'r.-', ...
				'MarkerFaceColor','r', ...
				'DisplayName','User selected one-sided segment');
		else
			hPoints = plot(ax, pathXY(:,1), pathXY(:,2), ...
				'r.-', ...
				'MarkerFaceColor','r', ...
				'DisplayName','User selected one-sided segment');
		end

	otherwise
		error('Unknown inputType. Use path, points, patch, aabb, directedpath, or onesidedsegment.');
end

if ~iscell(hPoints) && (isempty(hPoints) || ~isgraphics(hPoints))
	error('hPoints was not created. Check inputType and drawing object creation.');
end

% Handles for filled patch objects in patch mode
% hPatchObjects = gobjects(0);

% Handles for quiver objects in directed path and one-sided segment modes
% hQuiverObjects = gobjects(0);

% Freeze the axis limits so MATLAB does not auto-zoom when points are added
if ~flag_isGeoPlot
	ax.XLimMode = 'manual';
	ax.YLimMode = 'manual';
end

% Create the "exit" object
if flag_isGeoPlot
	% Do not use geopolyshape here because it requires Mapping Toolbox.
	% A NaN geoplot line is enough to create a clickable legend item.
	hExitPatch = geoplot(ax, nan, nan, ...
		'b-', ...
		'LineWidth',6, ...
		'DisplayName','Click Here To Exit');
else
	hExitPatch = patch(ax, 'XData',nan, ...
		'YData',nan, ...
		'FaceColor',[0 0 1], ...
		'DisplayName','Click Here To Exit');
end

% Force legend order
h_legend = legend(ax,[hPoints hExitPatch], ...
	'Interpreter','none', ...
	'Location','northeast');

% Prevent legend from adding a new entry every time the drawing updates
h_legend.AutoUpdate = 'off';

% Set ItemHitFcn
h_legend.ItemHitFcn = @(src,event) legendItemClicked(src,event);

set(h_fig, ...
	'WindowButtonDownFcn', @onClick, ...
	'WindowKeyPressFcn', @onKey, ...
	'WindowButtonMotionFcn', @onMouseMove, ...
	'WindowButtonUpFcn',   @onButtonUp);

title(ax, {'Click to add points. Right-click inserts gap. Click-drag shifts point or moves axis.', ...
	'(-) removes prior point. (d) deletes closest point. (i) inserts point. Press Enter to finish.'});


% If in aabb mode, keep only two opposite corners of the starting points while
% the user is clicking. The box is built from them when the user is done.
if strcmp(inputType,'aabb')
	validPoints = pathXY(~any(isnan(pathXY),2),:);

	if size(validPoints,1) >= 2
		pathXY = [min(validPoints,[],1); max(validPoints,[],1)];
	end
end

% If in onesidedsegment mode, return only the first two valid points of each segment
if strcmp(inputType,'onesidedsegment')
	pathXY = fcn_INTERNAL_keepFirstTwoValidPointsPerSubPath(pathXY);
	closedAreaXY = [];
end

% For the input types that use arrays of handles, set these up
hPoints = fcn_INTERNAL_checkHandlePoints(inputType,hPoints);

% For zooming, keep track of handle limits by storeing initial limits
s = fcn_INTERNAL_fillAxisLimits(s, flag_isGeoPlot, ax);

setappdata(figNum,'HoldPanState',s);


% updateDrawing();
hPoints = fcn_GetUserInputPath_updateDrawing(pathXY,(inputType), (hPoints), (figNum));

uiwait(figNum);    % block until uiresume or figure closed

% If in aabb mode, return the final aabb instead of the two raw clicked
% points. This must be after the wait, when the user is done clicking.
if strcmp(inputType,'aabb')
	pathXY = fcn_INTERNAL_buildaabbFromTwoPoints(pathXY);

	if size(pathXY,1) >= 5
		closedAreaXY = pathXY(1:end-1,:);
	end
end

	function currentPointXY = getCurrentPointXY(~,~)
		% Gets the cursor point in the coordinates of the axes being clicked
		% in. Never use gca here: another figure may be the current one.
		currentPoint = get(ax,'CurrentPoint');
		currentPointXY = currentPoint(1,1:2);
	end


	function legendItemClicked(~, event)
		s = getappdata(figNum,'HoldPanState');
		s.legendClicked = true;
		setappdata(figNum,'HoldPanState',s);

		% event.Peer      -> chart object associated with clicked legend item
		% event.Region    -> 'icon' or 'label'
		% event.SelectionType -> 'normal','extend','open','alt'

		h_Peer = event.Peer;
		h_PeerStruct = get(event.Peer);
		peerDisplayName = h_PeerStruct.DisplayName;

		% For debugging
		if 1==0
			fprintf(1,'Region: %s, SelectionType: %s, Name: %s \n', event.Region, event.SelectionType, peerDisplayName);
		end

		if strcmp(peerDisplayName,'Click Here To Exit')
			% set(h_fig, ...
			% 	'WindowButtonDownFcn', '', ...
			% 	'WindowKeyPressFcn', '', ...
			% 	'WindowButtonMotionFcn', '', ...
			% 	'WindowButtonUpFcn',   '');
			% h_legend.ItemHitFcn = [];
			% legend('off');
			uiresume(figNum);
		end

		if isprop(h_Peer,'Visible') || isfield(h_Peer,'Visible')
			h_Peer.Visible = toggle(h_Peer.Visible);   % toggle visibility
		end
	end

	function v = toggle(prev)
		if strcmp(prev,'on')
			v = 'off';
		else
			v = 'on';
		end
	end


	function onClick(src,event)
		% Called when a plot is clicked
		s = getappdata(figNum,'HoldPanState');

		if ~ishandle(ax)
			return;
		end

		sel = get(h_fig,'SelectionType');    % 'normal' left, 'alt' right, 'open' double
		subtitle(ax, sprintf('Sel: %s',sel));

		currentPointXY = getCurrentPointXY(src,event);
		x = currentPointXY(1);
		y = currentPointXY(2);

		% Check for clicks outside the previous axis. Ignore if this is the
		% case (this will happen if user clicks zoom +  or - buttons)
		if all(x>s.startXLim) || all(x<s.startXLim) || all(y>s.startYLim) || all(y<s.startYLim)
			return;
		end

		% Axis may have changed if user clicks zoom +, so check again
		s = fcn_INTERNAL_fillAxisLimits(s, flag_isGeoPlot, ax);
		if all(x>s.startXLim) || all(x<s.startXLim) || all(y>s.startYLim) || all(y<s.startYLim)
			return;
		end

		if strcmp(sel,'normal')           % only left-clicks add points or pans

			s.active = true;
			s.button = sel;
			s.hasDragged = false;

			% starting data point in axes coordinates
			currentPointXY = getCurrentPointXY(src,event);
			s.startPoint = currentPointXY;

			% Get current axis limits
			s = fcn_INTERNAL_fillAxisLimits(s, flag_isGeoPlot, ax);

			% Check whether the click is close to an existing point
			closestIndex = fcn_INTERNAL_findNearestPointIndex( ...
				s.startXLim, s.startYLim, pathXY, currentPointXY, 0.01);

			s.MoveIndex = closestIndex;

			% Save current state
			setappdata(figNum,'HoldPanState',s);

			% enable motion callback
			set(figNum,'WindowButtonMotionFcn',@onMouseMove);

		elseif strcmp(sel,'alt')
			pathXY(end+1,:) = [nan nan];         % append nan

			s = getappdata(figNum,'HoldPanState');
			s.active = false;
			s.hasDragged = false;
			s.ignoreNextButtonUp = true;
			setappdata(figNum,'HoldPanState',s);

			% For the input types that use arrays of handles, set these up
			hPoints = fcn_INTERNAL_checkHandlePoints(inputType,hPoints);

			% updateDrawing();                      % update immediately	    else
			hPoints = fcn_GetUserInputPath_updateDrawing(pathXY,(inputType), (hPoints), (figNum));

			return;
		end
	end

	function onMouseMove(src,event)
		s = getappdata(figNum,'HoldPanState');

		currentPointXY = getCurrentPointXY(src,event);
		x = currentPointXY(1);
		y = currentPointXY(2);

		% Make sure click was within the plot's prior boundaries
		if all(x>s.startXLim) || all(x<s.startXLim) || all(y>s.startYLim) || all(y<s.startYLim)
			s.active = false;
			setappdata(figNum,'HoldPanState',s);
			return;
		end

		subtitle(ax, ['(X,Y) = (', num2str(currentPointXY(1)), ', ',num2str(currentPointXY(2)), ')']);


		% If mouse is not down, only update coordinate display.
		if ~s.active
			return;
		end

		positionChange = currentPointXY - s.startPoint;

		xAxisRange = s.startXLim(2) - s.startXLim(1);
		yAxisRange = s.startYLim(2) - s.startYLim(1);

		% Don't pan if the plot hasn't started yet
		if xAxisRange == 0 || yAxisRange == 0
			return;
		end

		normalizedChange = norm(positionChange ./ [xAxisRange yAxisRange]);

		% Ignore tiny mouse movements during normal clicks
		dragThreshold = 0.02;

		if normalizedChange < dragThreshold
			return;
		end

		s.hasDragged = true;
		setappdata(figNum,'HoldPanState',s);

		if isempty(s.MoveIndex)

			% Pan mode


			if flag_isGeoPlot
				% currentPointXY is stored as [Latitude Longitude]
				dLat = currentPointXY(1) - s.startPoint(1);
				dLon = currentPointXY(2) - s.startPoint(2);

				% For GeographicAxes:
				% s.startXLim stores latitude limits
				% s.startYLim stores longitude limits
				newLatitudeLimits  = s.startXLim - dLat;
				newLongitudeLimits = s.startYLim - dLon;

				geolimits(ax,newLatitudeLimits,newLongitudeLimits);
			else
				dx = currentPointXY(1) - s.startPoint(1);
				dy = currentPointXY(2) - s.startPoint(2);

				ax.XLim = s.startXLim - dx;
				ax.YLim = s.startYLim - dy;
			end

		else
			% Move point mode
			xl = s.startXLim;
			yl = s.startYLim;

			newx = max(min(currentPointXY(1),xl(2)),xl(1));
			newy = max(min(currentPointXY(2),yl(2)),yl(1));

			pathXY(s.MoveIndex,:) = [newx newy];

			% Check for the input types that use arrays of handles
			if iscell(hPoints)
				temp = hPoints{2};
				for ith_handle = 1:length(temp)
					thisHandle = temp(ith_handle);
					delete(thisHandle);
				end
				delete(temp);
				hPoints = fcn_INTERNAL_checkHandlePoints(inputType,hPoints);
				fcn_GetUserInputPath_updateDrawing(pathXY,('path'), (hPoints{1}), (figNum));

			else
				hPoints = fcn_GetUserInputPath_updateDrawing(pathXY,(inputType), (hPoints), (figNum));

			end


		end

		drawnow limitrate;
	end

	function onButtonUp(src,event)


		s = getappdata(figNum,'HoldPanState');


		if isfield(s,'ignoreNextButtonUp') && s.ignoreNextButtonUp
			s.ignoreNextButtonUp = false;
			setappdata(figNum,'HoldPanState',s);
			return;
		end

		if s.active
			s.active = false;
		end

		if s.legendClicked
			s.legendClicked = false;
			setappdata(figNum,'HoldPanState',s);
			return;
		end

		% If the user dragged, do not add a new point
		if isfield(s,'hasDragged') && s.hasDragged
			s.hasDragged = false; % Shut off dragging
			setappdata(figNum,'HoldPanState',s); % Save current state
		else

			% If no drag occurred, treat this as a click and add a point
			currentPointXY = getCurrentPointXY(src,event);
			x = currentPointXY(1);
			y = currentPointXY(2);

			%%%%%%%%%%%%%%
			% Check for zoom event. If user hits zoom, the x or y value
			% will be outside the limits
			if all(x>s.startXLim) || all(x<s.startXLim) || all(y>s.startYLim) || all(y<s.startYLim)
				return;
			end

			% Axis may have changed if user clicks zoom +, so check again
			s = fcn_INTERNAL_fillAxisLimits(s, flag_isGeoPlot, ax);
			setappdata(figNum,'HoldPanState',s);
			if all(x>s.startXLim) || all(x<s.startXLim) || all(y>s.startYLim) || all(y<s.startYLim)
				return;
			end

			%%%%%%%%%%%%%%%%%%

			if strcmp(inputType,'aabb')
				validRows = ~any(isnan(pathXY),2);
				NvalidPoints = sum(validRows);

				if all(isnan(pathXY),'all')
					pathXY(1,:) = [x, y];

				elseif NvalidPoints < 2
					pathXY(end+1,:) = [x, y];

				else
					validIndices = find(validRows);
					pathXY(validIndices(2),:) = [x, y];
				end

			elseif strcmp(inputType,'onesidedsegment')

				newPointXY = [x y];

				if isempty(pathXY) || all(isnan(pathXY),'all')
					pathXY = newPointXY;
				else
					pathXY = fcn_INTERNAL_addPointToOneSidedSegmentPath(pathXY,newPointXY);
				end

				pathXY = fcn_INTERNAL_keepFirstTwoValidPointsPerSubPath(pathXY);



			else
				if all(isnan(pathXY),'all')
					% If nothing but NaN values, replace entire array with the first value
					pathXY = [x, y];
				else
					pathXY(end+1,:) = [x y];
				end
			end

			setappdata(figNum,'HoldPanState',s);
		end

		% For debugging
		if 1==0
			disp(pathXY);
		end

		% For the input types that use arrays of handles, set these up
		hPoints = fcn_INTERNAL_checkHandlePoints(inputType, hPoints);

		% updateDrawing();
		hPoints = fcn_GetUserInputPath_updateDrawing(pathXY,(inputType), (hPoints), (figNum));

	end

	function onKey(src,event)
		% User pressed a key on the keyboard
		keyPress = event.Key;
		% if strcmp(event.Key,'return')
		% end

		switch keyPress
			case 'return'     % finish on Enter
				uiresume(figNum);

				% disp('Points collected:');
				% disp(pts);
				% uiresume(h_fig);               % optional: resume if waiting
				% close(h_fig);                  % optional: close figure

			case {'hyphen','subtract'} % Removes the last point
				if size(pathXY,1)>0
					pathXY(end,:) = [];
				end
				if isempty(pathXY)
					pathXY = [nan nan];
				end

				% For the input types that use arrays of handles, set these up
				hPoints = fcn_INTERNAL_checkHandlePoints(inputType,hPoints);

				% updateDrawing();
				hPoints = fcn_GetUserInputPath_updateDrawing(pathXY,(inputType), (hPoints), (figNum));

			case 'i' % Insert a new point into the nearest path segment

				% Get current cursor point
				currentPointXY = getCurrentPointXY(src,event);

				if strcmp(inputType,'aabb')
					% aabb mode only keeps two corner points
					validRows = ~any(isnan(pathXY),2);
					NvalidPoints = sum(validRows);

					if isempty(pathXY) || all(isnan(pathXY),'all')
						pathXY = currentPointXY;

					elseif NvalidPoints < 2
						pathXY(end+1,:) = currentPointXY;

					else
						% Replace second corner if two already exist
						validIndices = find(validRows);
						pathXY(validIndices(2),:) = currentPointXY;
					end

				elseif strcmp(inputType,'onesidedsegment')
					% onesidedsegment keeps two points per segment/subpath
					if isempty(pathXY) || all(isnan(pathXY),'all')
						pathXY = currentPointXY;
					else
						pathXY = fcn_INTERNAL_addPointToOneSidedSegmentPath(pathXY,currentPointXY);
					end
					pathXY = fcn_INTERNAL_keepFirstTwoValidPointsPerSubPath(pathXY);

				elseif strcmp(inputType,'points')
					% In points mode there are no line segments, so append the point.
					if isempty(pathXY) || all(isnan(pathXY),'all')
						pathXY = currentPointXY;
					else
						pathXY(end+1,:) = currentPointXY;
					end

				else
					% In path and patch modes, insert the point into the nearest segment.

					if isempty(pathXY) || all(isnan(pathXY),'all')
						pathXY = currentPointXY;

					else
						% Break path into subpaths because snap/insertion cannot work
						% directly across [NaN NaN] separator rows.
						cellArrayOfSubPathIndices = fcn_INTERNAL_findSubPathIndices(pathXY);

						nearestDistance = inf;
						first_path_point_index = [];
						second_path_point_index = [];
						flag_isStartOrEnd = 0;

						for ith_subpath = 1:length(cellArrayOfSubPathIndices)

							thisIndices = cellArrayOfSubPathIndices{ith_subpath};
							thisSubPath = pathXY(thisIndices,:);

							% Skip empty or invalid subpaths
							if isempty(thisSubPath) || all(isnan(thisSubPath),'all')
								continue;
							end

							thisOffsetIndex = thisIndices(1);

							if size(thisSubPath,1) == 1
								% With only one point, compare directly to that point.
								thisDistance = sum((thisSubPath(1,:) - currentPointXY).^2);

								if thisDistance < nearestDistance
									nearestDistance = thisDistance;
									first_path_point_index = thisOffsetIndex;
									second_path_point_index = thisOffsetIndex;
									flag_isStartOrEnd = 1;
								end

							else
								% Snap point onto nearest path segment
								[closest_path_point,~,~, ...
									this_first_path_point_index, ...
									this_second_path_point_index, ...
									~] = fcn_Path_snapPointOntoNearestPath(currentPointXY, thisSubPath, -1);

								thisDistance = sum((closest_path_point-currentPointXY).^2,2);

								if thisDistance < nearestDistance
									nearestDistance = thisDistance;
									first_path_point_index = this_first_path_point_index + thisOffsetIndex - 1;
									second_path_point_index = this_second_path_point_index + thisOffsetIndex - 1;

									flag_isStartOrEnd = 0;
									if this_first_path_point_index == this_second_path_point_index
										if this_first_path_point_index == 1
											flag_isStartOrEnd = -1;
										else
											flag_isStartOrEnd = 1;
										end
									end
								end
							end
						end

						% If no valid insertion location was found, append as fallback
						if isempty(first_path_point_index) || isempty(second_path_point_index)
							pathXY(end+1,:) = currentPointXY;

						elseif first_path_point_index == second_path_point_index

							if first_path_point_index == 1
								% Insert at very front
								pathXY = [currentPointXY; pathXY];

							elseif first_path_point_index == size(pathXY,1)
								% Insert at very end
								pathXY = [pathXY; currentPointXY];

							elseif flag_isStartOrEnd == -1
								% Insert at front of subsegment but not very front
								pathXY = [pathXY(1:first_path_point_index-1,:); ...
									currentPointXY; ...
									pathXY(first_path_point_index:end,:)];

							else
								% Insert at end of subsegment but not very end
								pathXY = [pathXY(1:first_path_point_index,:); ...
									currentPointXY; ...
									pathXY(first_path_point_index+1:end,:)];
							end

						else
							% Insert between nearest segment endpoints
							pathXY = [pathXY(1:first_path_point_index,:); ...
								currentPointXY; ...
								pathXY(second_path_point_index:end,:)];
						end
					end
				end

				% For the input types that use arrays of handles, set these up
				hPoints = fcn_INTERNAL_checkHandlePoints(inputType,hPoints);

				% updateDrawing();
				hPoints = fcn_GetUserInputPath_updateDrawing(pathXY,(inputType), (hPoints), (figNum));

			case 'd' % Delete a point
				if size(pathXY,1)<2
					pathXY = [nan nan];
					return;
				end

				% Find closest point
				currentPointXY = getCurrentPointXY(src,event);

				% Get current axis limits
				s = getappdata(figNum,'HoldPanState');
				s = fcn_INTERNAL_fillAxisLimits(s, flag_isGeoPlot, ax);

				%%%%%%%%%%%%%
				% FORMAT:
				% closestIndex = fcn_INTERNAL_findNearestPointIndex(xlimits, ylimits, pathXY, currentPointXY, threshold)
				closestIndex = fcn_INTERNAL_findNearestPointIndex(s.startXLim, s.startYLim, pathXY, currentPointXY, 1);

				% Remove it from the list
				pathXY(closestIndex,:) = [];

				% For the input types that use arrays of handles, set these up
				hPoints = fcn_INTERNAL_checkHandlePoints(inputType,hPoints);

				% updateDrawing();
				hPoints = fcn_GetUserInputPath_updateDrawing(pathXY,(inputType), (hPoints), (figNum));

			otherwise
				% No action for this keypress
		end

		setappdata(figNum,'HoldPanState',s);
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
if ishandle(figNum)

	if ~flag_priorDataWasPlotted
		close(figNum);
	else

        % Delete the patch
        delete(hExitPatch);

        % Put back the legend that was there before, if any
        fcn_INTERNAL_restoreLegend(ax, savedLegend);

        % Put back the title and subtitle
        ax.Title.String    = savedTitle;
        ax.Subtitle.String = savedSubtitle;

        % Restore Window functions
        set(h_fig,'WindowButtonDownFcn', copiedWindowButtonDownFcn);
        set(h_fig,'WindowKeyPressFcn', copiedWindowKeyPressFcn);
    	set(h_fig,'WindowButtonMotionFcn', copiedWindowButtonMotionFcn);
    	set(h_fig,'WindowButtonUpFcn', copiedWindowButtonUpFcn);

		if iscell(hPoints)
			for ith_value = 1:length(hPoints)
				thisHandle = hPoints{ith_value};
				delete(thisHandle);
			end
		else
			delete(hPoints);
		end
	end
	
end

if flag_do_plots
	% Nothing to do

end

if flag_do_debug
	fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end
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

%% fcn_INTERNAL_saveLegend
function savedLegend = fcn_INTERNAL_saveLegend(ax)
% Saves what is needed to make the legend of the axes again. Returns empty if
% the axes have no legend. (MATLAB cannot copy a legend without its axes.)

savedLegend = [];
h_legend = ax.Legend;
if isempty(h_legend)
	return;
end

% The plotted objects listed in the legend, and their labels. PlotChildren is
% not in MATLAB's documentation, but is the only record of which objects are
% listed.
savedLegend.plotObjects = h_legend.PlotChildren(:);
savedLegend.labels      = h_legend.String(:);
savedLegend.titleString = h_legend.Title.String;

% AutoUpdate is last, so that it is also put back last
propertyNames = {'Location','Orientation','NumColumns','Interpreter', ...
	'FontSize','Box','Visible','ItemHitFcn','AutoUpdate'};
if strcmp(h_legend.Location,'none')
	propertyNames = [{'Units','Position'}, propertyNames]; % Placed by hand
end
savedLegend.propertyNames  = propertyNames;
savedLegend.propertyValues = get(h_legend,propertyNames);
end % Ends fcn_INTERNAL_saveLegend

%% fcn_INTERNAL_restoreLegend
function fcn_INTERNAL_restoreLegend(ax, savedLegend)
% Removes the current legend of the axes and makes the saved one again

if ~isempty(ax.Legend)
	delete(ax.Legend);
end
if isempty(savedLegend)
	return;
end

% Leave out objects that were deleted in the meantime
flagsStillThere = isgraphics(savedLegend.plotObjects);
if ~any(flagsStillThere)
	return;
end

h_legend = legend(ax, savedLegend.plotObjects(flagsStillThere), savedLegend.labels(flagsStillThere));
set(h_legend, savedLegend.propertyNames, savedLegend.propertyValues);
if ~isempty(savedLegend.titleString)
	h_legend.Title.String = savedLegend.titleString;
end
end % Ends fcn_INTERNAL_restoreLegend

%% fcn_INTERNAL_findNearestPointIndex
function closestIndex = fcn_INTERNAL_findNearestPointIndex(xlimits, ylimits, pathXY, currentPointXY, threshold)
% Check to see if mouse click is on top of existing point
% Find nearest point in the clicked handle

xAxisRange = xlimits(2) - xlimits(1);
yAxisRange = ylimits(2) - ylimits(1);

Npoints = size(pathXY,1);
xyDifferences = pathXY- ones(Npoints,1)*currentPointXY;

normalizedDifferences = xyDifferences./[xAxisRange yAxisRange];


distanceFromPointsSquared = sum(normalizedDifferences.^2,2);
[minDistanceSquared,ind] = min(distanceFromPointsSquared,[],1,'omitnan');

% For debugging
if 1==0
	fprintf(1,'%.6f\n',minDistanceSquared);
end

if minDistanceSquared<threshold^2
	closestIndex = ind;
else
	% Leave move index empty if not a click and drag
	closestIndex = [];
end
end % Ends fcn_INTERNAL_findNearestPointIndex

%% fcn_INTERNAL_splitPathByNaNs
function subPaths = fcn_INTERNAL_splitPathByNaNs(pathXY)
% Splits pathXY into subpaths separated by NaN rows.
%
% Example:
%   [0 0
%    1 0
%    NaN NaN
%    1 1
%    0 1]
%
% becomes:
%   subPaths{1} = [0 0; 1 0]
%   subPaths{2} = [1 1; 0 1]

subPaths = {};

if isempty(pathXY)
	return;
end

nanRows = any(isnan(pathXY),2);

currentSubPath = [];

for ith_row = 1:size(pathXY,1)

	if nanRows(ith_row)
		if ~isempty(currentSubPath)
			subPaths{end+1} = currentSubPath; %#ok<AGROW>
			currentSubPath = [];
		end
	else
		currentSubPath = [currentSubPath; pathXY(ith_row,:)]; %#ok<AGROW>
	end
end

% Add final subpath if it exists
if ~isempty(currentSubPath)
	subPaths{end+1} = currentSubPath;
end

end % Ends fcn_INTERNAL_splitPathByNaNs

%% fcn_INTERNAL_findSubPathIndices
function subPathIndices = fcn_INTERNAL_findSubPathIndices(pathXY)
% Finds the row numbers of each subpath, the parts between NaN rows. For
% example, 5 rows with NaN in row 3 give {[1;2], [4;5]}.

rowIsPoint = ~any(isnan(pathXY),2);
changes = diff([false; rowIsPoint; false]); % 1 where a subpath starts, -1 just after it ends
startRows = find(changes==1);
endRows   = find(changes==-1)-1;

subPathIndices = cell(1,length(startRows));
for ith_subpath = 1:length(startRows)
	subPathIndices{ith_subpath} = (startRows(ith_subpath):endRows(ith_subpath))';
end
end % Ends fcn_INTERNAL_findSubPathIndices

%% fcn_INTERNAL_buildaabbFromTwoPoints
function aabbXY = fcn_INTERNAL_buildaabbFromTwoPoints(pathXY)
% Builds an axis-aligned bounding box from two selected corner points.
%
% INPUTS:
%   pathXY - Nx2 array. The first two valid points are used as opposite
%            corners of the aabb.
%
% OUTPUTS:
%   aabbXY - 5x2 array defining the closed aabb outline. If fewer than two
%            valid points are available, the valid clicked points are returned.

% Remove NaN separator rows
validPoints = pathXY(~any(isnan(pathXY),2),:);

if isempty(validPoints)
	aabbXY = [nan nan];
	return;
end

if size(validPoints,1) < 2
	aabbXY = validPoints;
	return;
end

% Use the first two valid points as opposite corners
point1 = validPoints(1,:);
point2 = validPoints(2,:);

% For normal axes, columns are X and Y.
% For geographic axes, columns are latitude/longitude or longitude/latitude
% depending on how the rest of the function stores them. In both cases,
% the aabb is built using column-wise min/max values.
minFirstColumn  = min(point1(1), point2(1));
maxFirstColumn  = max(point1(1), point2(1));
minSecondColumn = min(point1(2), point2(2));
maxSecondColumn = max(point1(2), point2(2));

% Build closed box outline
aabbXY = [
	minFirstColumn  minSecondColumn
	maxFirstColumn  minSecondColumn
	maxFirstColumn  maxSecondColumn
	minFirstColumn  maxSecondColumn
	minFirstColumn  minSecondColumn
	];

end % Ends fcn_INTERNAL_buildaabbFromTwoPoints

%% fcn_INTERNAL_addPointToOneSidedSegmentPath
function pathXY = fcn_INTERNAL_addPointToOneSidedSegmentPath(pathXY,newPointXY)
% Adds a point to the current one-sided segment subpath.
%
% Each one-sided segment subpath can contain up to two valid points:
% start point and end point. A [NaN NaN] row separates independent segments.
%
% If the current subpath has fewer than two points, the new point is appended.
% If the current subpath already has two points, the second point is replaced.

if isempty(pathXY) || all(isnan(pathXY),'all')
	pathXY = newPointXY;
	return;
end

nanRows = any(isnan(pathXY),2);

% Find the start index of the current subpath after the last NaN row
lastNaNIndex = find(nanRows,1,'last');

if isempty(lastNaNIndex)
	currentSubPathStartIndex = 1;
else
	currentSubPathStartIndex = lastNaNIndex + 1;
end

% If the path ends with NaN, start a new segment
if currentSubPathStartIndex > size(pathXY,1)
	pathXY(end+1,:) = newPointXY;
	return;
end

currentIndices = currentSubPathStartIndex:size(pathXY,1);
currentValidRows = currentIndices(~any(isnan(pathXY(currentIndices,:)),2));

if isempty(currentValidRows)
	pathXY(end+1,:) = newPointXY;

elseif length(currentValidRows) < 2
	pathXY(end+1,:) = newPointXY;

else
	% Replace the second point of the current segment
	pathXY(currentValidRows(2),:) = newPointXY;
end

end % Ends fcn_INTERNAL_addPointToOneSidedSegmentPath

%% fcn_INTERNAL_keepFirstTwoValidPointsPerSubPath
function cleanPathXY = fcn_INTERNAL_keepFirstTwoValidPointsPerSubPath(pathXY)
% Keeps only the first two valid points from each subpath separated by NaNs.
%
% This is used by onesidedsegment mode, where each independent segment is
% defined by two points: start point and end point.

cleanPathXY = [];

if isempty(pathXY)
	cleanPathXY = [nan nan];
	return;
end

subPaths = fcn_INTERNAL_splitPathByNaNs(pathXY);

if isempty(subPaths)
	cleanPathXY = [nan nan];
	return;
end

for ith_subpath = 1:length(subPaths)

	thisSubPath = subPaths{ith_subpath};

	if isempty(thisSubPath)
		continue;
	end

	if size(thisSubPath,1) == 1
		thisCleanSubPath = thisSubPath(1,:);
	else
		thisCleanSubPath = thisSubPath(1:2,:);
	end

	if isempty(cleanPathXY)
		cleanPathXY = thisCleanSubPath;
	else
		cleanPathXY = [cleanPathXY; nan nan; thisCleanSubPath]; %#ok<AGROW>
	end
end

if isempty(cleanPathXY)
	cleanPathXY = [nan nan];
end

end % Ends fcn_INTERNAL_keepFirstTwoValidPointsPerSubPath


%% fcn_INTERNAL_checkHandlePoints
function hPoints = fcn_INTERNAL_checkHandlePoints(inputType,hPoints)
% For the input types that use arrays of handles, set these up
if any(strcmp(inputType,{'patch','directedpath','onesidedsegment'}))
	if ~iscell(hPoints)
		temp = hPoints;
		hPoints = cell(2,1);
		hPoints{1} = temp;
		hPoints{2} = gobjects(0);
	end
end
end % Ends fcn_INTERNAL_checkHandlePoints

%% fcn_INTERNAL_fillAxisLimits
function s = fcn_INTERNAL_fillAxisLimits(s, flag_isGeoPlot, ax)
if flag_isGeoPlot
	[latlimOut,lonlimOut] = geolimits(ax);

	% In GeographicAxes, pathXY is stored as [Latitude Longitude].
	% Therefore, startXLim corresponds to the first column latitude,
	% and startYLim corresponds to the second column longitude.
	s.startXLim = latlimOut;
	s.startYLim = lonlimOut;
else
	s.startXLim = ax.XLim;
	s.startYLim = ax.YLim;
end
end % Ends fcn_INTERNAL_fillAxisLimits