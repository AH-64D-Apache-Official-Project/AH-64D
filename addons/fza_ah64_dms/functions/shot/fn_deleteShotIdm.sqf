/* ----------------------------------------------------------------------------
Function: fza_dms_fnc_deleteShotIdm

Description:
    Deletes the shots other aircraft have reported, leaving the aircraft's own.

Parameters:
    _heli - The helicopter

Returns:
    Nothing

Examples:
    --- Code
    [_heli] call fza_dms_fnc_deleteShotIdm
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_dms\headers\constants.h"
params ["_heli"];

private _file = (_heli getVariable ["fza_dms_shotAt", []]) select [0, POINT_COUNT_SHOT_OWN];
while {count _file < POINT_COUNT_SHOT} do {_file pushBack -1};
[_heli, "fza_dms_shotAt", _file] call fza_fnc_updateNetworkGlobal;
