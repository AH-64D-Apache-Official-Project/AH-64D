/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_msgAck

Description:
    An aircraft has acknowledged a message sent from this machine.

Parameters:
    _id - The message's ID
    _from - The helicopter that has it

Returns:
    Nothing

Examples:
    --- Code
    ["4_12", _other] call fza_comms_fnc_msgAck
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_id", "_from"];

{
    if ((_x # 0) == _id) exitWith {_x set [4, (_x # 4) select {(_x # 0) != _from}]};
} forEach fza_comms_pending;
fza_comms_pending = fza_comms_pending select {(_x # 4) isNotEqualTo []};
