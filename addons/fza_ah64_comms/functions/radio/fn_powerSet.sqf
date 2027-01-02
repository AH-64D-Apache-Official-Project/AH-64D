/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_powerSet

Description:
    Sets FM1's amplifier.

Parameters:
    _heli  - The helicopter
    _power - COMMS_FM1_LOW, _NORM, _HIGH or _OFF

Returns:
    Nothing

Examples:
    --- Code
    [_heli, COMMS_FM1_HIGH] call fza_comms_fnc_powerSet
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_power"];

[_heli, "fza_comms_fm1Power", _power] call fza_fnc_updateNetworkGlobal;
[_heli, COMMS_FM1] call fza_comms_fnc_acreTune;
[_heli] call fza_comms_fnc_ufdUpdate;
