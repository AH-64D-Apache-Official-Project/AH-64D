/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_viewState

Description:
    One MPD's BRT and DAY/NIGHT/MONO knobs. Each crew station has its own
    MPDs, so each has its own knobs. [brt 0-1, mode] (MPD_VIEW_* indices)

Parameters:
    _heli - The helicopter
    _seat - "plt" or "cpg"
    _side - The MPD, 0 left or 1 right

Returns:
    The settings

Examples:
    --- Code
    ([_heli, "plt", 0] call fza_mpd_fnc_viewState) # MPD_VIEW_MODE
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_mpd\headers\mfdConstants.h"
params ["_heli", "_seat", "_side"];

private _mpd = _seat + (["_lmpd", "_rmpd"] select _side);
[_heli animationPhase (_mpd + "_brt"), round (MPD_MODE_MONO * (_heli animationPhase (_mpd + "_mode")))]
