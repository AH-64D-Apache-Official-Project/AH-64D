/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_inbox

Description:
    The messages an aircraft has received and not stored or deleted yet, oldest first.

Parameters:
    _heli - The helicopter

Returns:
    Array of [ID, type, call sign, time received, what it holds]

Examples:
    --- Code
    [_heli] call fza_comms_fnc_inbox
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli"];

private _list = [];
{
    private _message = _heli getVariable ["fza_comms_msg_" + _x, []];
    if (_message isNotEqualTo []) then {_list pushBack ([_x] + _message)};
} forEach (_heli getVariable ["fza_comms_inbox", []]);
_list
