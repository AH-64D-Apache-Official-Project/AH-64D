/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_seatLeft

Description:
    Ends whatever the player was transmitting as they leave the aircraft or it is lost.

Parameters:
    _heli - The helicopter
    _role - The crew station left
    _unit - Who left

Returns:
    Nothing

Examples:
    --- Code
    [_heli, "driver", player] call fza_comms_fnc_seatLeft
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "", "_unit"];

if (_unit != player || {(fza_comms_seat # 0) != _heli}) exitWith {};
call fza_comms_fnc_acreLeft;
fza_comms_seat = [objNull, ""];
