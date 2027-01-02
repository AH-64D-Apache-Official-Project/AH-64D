/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_videoState

Description:
    The video settings of one MPD, the VIDEO page's: changed in place, but for
    the VID knob, which is the local crew station's own. Each MPD has its own. [underlay, view, sharp, color, symb, g/s, VID knob, VSEL]
    (MPD_VIDEO_* indices)

Parameters:
    _heli - The helicopter
    _side - The MPD, 0 left or 1 right

Returns:
    The settings

Examples:
    --- Code
    ([_heli, 0] call fza_mpd_fnc_videoState) set [MPD_VIDEO_VIEW, MPD_VIDEO_VIEW_WIDE]
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_mpd\headers\mfdConstants.h"
params ["_heli", "_side"];

private _all = _heli getVariable "fza_mpd_video";
if (isNil "_all") then {
    _all = [0, 1] apply {[MPD_VIDEO_SRC_NONE, MPD_VIDEO_VIEW_NORM, 0, 0, 0, false, 0, true]};
    _heli setVariable ["fza_mpd_video", _all];
};
private _seat = [_heli] call fza_fnc_getSeat;
if (isNil "_seat") then {_seat = "plt"};
private _video = _all # _side;
// -1 to 1, with a detent at the centre
private _knob = 2 * (_heli animationPhase (_seat + (["_lmpd_vid", "_rmpd_vid"] select _side))) - 1;
_video set [MPD_VIDEO_KNOB, [_knob, 0] select (abs _knob < 0.06)];
_video
