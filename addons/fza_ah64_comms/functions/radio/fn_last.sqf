/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_last

Description:
    Swaps what a radio is on with what it was on before.

Parameters:
    _heli  - The helicopter
    _radio - 0 VHF, 1 UHF, 2 FM1, 3 FM2

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 0] call fza_comms_fnc_last
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "_radio"];

([_heli, _radio] call fza_comms_fnc_radio) params ["_current", "_last"];
[_heli, "fza_comms_radio_" + str _radio, [_last, _current]] call fza_fnc_updateNetworkGlobal;
[_heli, _radio] call fza_comms_fnc_acreTune;
[_heli] call fza_comms_fnc_ufdUpdate;
