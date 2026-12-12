/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_restoreValues

Description:
    Writes the display values and text that otherwise only change on an event
    (the page indices, ACQ list open flags and KU) from this player's own
    state, so any written by another mod do not last. The rest are rewritten
    as they are drawn. Display values are local to each machine.

Parameters:
    _heli - The helicopter

Returns:
    Nothing

Examples:
    [_heli] call fza_mpd_fnc_restoreValues;

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_mpd\headers\mfdConstants.h"
params ["_heli"];

private _mpdState = _heli getVariable "fza_mpd_mpdState";
private _acqMenu  = _heli getVariable ["fza_mpd_acqMenu", [false, false]];
_heli setUserMFDValue [MFD_IND_PAGE_LEFT,  _mpdState # 0 # 1];
_heli setUserMFDValue [MFD_IND_PAGE_RIGHT, _mpdState # 1 # 1];
_heli setUserMFDValue [MFD_IND_ACQ_OPEN_L, BOOLTONUM(_acqMenu # 0)];
_heli setUserMFDValue [MFD_IND_ACQ_OPEN_R, BOOLTONUM(_acqMenu # 1)];
[_heli] call fza_ku_fnc_updateScreen;
