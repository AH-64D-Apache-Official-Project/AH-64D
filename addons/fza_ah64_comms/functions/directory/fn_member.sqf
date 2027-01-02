/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_member

Description:
    An aircraft's place in the directory, as the server gave it out.

Parameters:
    _heli - The helicopter

Returns:
    Array - [call sign, subscriber ID, source], the first two "" until the server has answered

Examples:
    --- Code
    [_heli] call fza_comms_fnc_member
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli"];

private _member = _heli getVariable ["fza_comms_member", []];
if !(_member isEqualType []) then {_member = []};
_member params [["_callSign", "", [""]], ["_id", "", [""]], ["_source", SOURCE_AUTO, [""]]];
[_callSign, _id, _source]
