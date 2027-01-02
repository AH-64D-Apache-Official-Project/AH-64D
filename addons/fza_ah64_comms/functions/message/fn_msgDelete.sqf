/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_msgDelete

Description:
    Takes a received message off the list, on the machine that has the aircraft.

Parameters:
    _heli - The helicopter
    _id - The message's ID

Returns:
    Nothing

Examples:
    --- Code
    [_heli, "4_12"] call fza_comms_fnc_msgDelete
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "_id"];

if (isNull _heli) exitWith {};
if (!local _heli) exitWith {["fza_comms_msgDelete", _this, _heli] call CBA_fnc_targetEvent};
private _inbox = _heli getVariable ["fza_comms_inbox", []];
if !(_id in _inbox) exitWith {};
_heli setVariable ["fza_comms_inbox", _inbox - [_id], true];
_heli setVariable ["fza_comms_msg_" + _id, nil, true];
