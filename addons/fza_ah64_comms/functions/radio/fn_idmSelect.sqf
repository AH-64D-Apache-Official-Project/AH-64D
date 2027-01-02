/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_idmSelect

Description:
    Selects the radio the player's crew station sends data on.

Parameters:
    _heli  - The helicopter
    _radio - 0 VHF, 1 UHF, 2 FM1, 3 FM2

Returns:
    Nothing

Examples:
    --- Code
    [_heli, COMMS_FM2] call fza_comms_fnc_idmSelect
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "_radio"];

private _seat = [_heli] call fza_fnc_getSeat;
if (isNil "_seat") exitWith {};
[_heli, "fza_comms_idm_" + _seat, _radio] call fza_fnc_updateNetworkGlobal;
[_heli] call fza_comms_fnc_ufdUpdate;
