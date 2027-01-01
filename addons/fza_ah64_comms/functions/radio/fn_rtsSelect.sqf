/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_rtsSelect

Description:
    Selects the radio the player's crew station transmits on. A transmission under way is ended first.

Parameters:
    _heli  - The helicopter
    _radio - 0 VHF, 1 UHF, 2 FM1, 3 FM2

Returns:
    Nothing

Examples:
    --- Code
    [_heli, COMMS_FM1] call fza_comms_fnc_rtsSelect
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "_radio"];

private _seat = [_heli] call fza_fnc_getSeat;
if (isNil "_seat") exitWith {};
[_heli, false] call fza_comms_fnc_acreTalk;
[_heli, "fza_comms_rts_" + _seat, _radio] call fza_fnc_updateNetworkGlobal;
[_heli, true] call fza_comms_fnc_acreSync;
[_heli, true] call fza_comms_fnc_chatChannel;
[_heli] call fza_comms_fnc_ufdUpdate;
