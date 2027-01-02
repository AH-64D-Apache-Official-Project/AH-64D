/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_shots

Description:
    The places an aircraft has shot at, for a report.

Parameters:
    _heli - The helicopter
    _own - Only its own, not those it was told of

Returns:
    Array of [symbol, missile type, time of launch, position]

Examples:
    --- Code
    [_heli, true] call fza_comms_fnc_shots
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_dms\headers\constants.h"
params ["_heli", "_own"];

private _file = _heli getVariable ["fza_dms_shotAt", []];
if (_own) then {_file = _file select [0, POINT_COUNT_SHOT_OWN]};
(_file select {_x isNotEqualTo -1}) apply {_x select [1, 4]}
