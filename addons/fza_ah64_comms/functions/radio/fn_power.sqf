/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_power

Description:
    The power a radio transmits with. Only FM1's can be set, by its amplifier.

Parameters:
    _heli  - The helicopter
    _radio - 0 VHF, 1 UHF, 2 FM1, 3 FM2

Returns:
    Number - milliwatts

Examples:
    --- Code
    [_heli, COMMS_FM1] call fza_comms_fnc_power
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_radio"];

if (_radio != COMMS_FM1) exitWith {COMMS_POWER # _radio};
COMMS_FM1_POWER param [_heli getVariable ["fza_comms_fm1Power", COMMS_FM1_NORM], COMMS_FM1_POWER # COMMS_FM1_NORM]
