/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_rts

Description:
    The radio a crew station transmits on. The pilot starts on VHF, the CPG on FM1.

Parameters:
    _heli - The helicopter
    _seat - "plt" or "cpg" (default: the player's)

Returns:
    Number - 0 VHF, 1 UHF, 2 FM1, 3 FM2

Examples:
    --- Code
    [_heli] call fza_comms_fnc_rts
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_seat"];

if (isNil "_seat") then {_seat = [_heli] call fza_fnc_getSeat};
if (isNil "_seat") exitWith {COMMS_VHF};
private _radio = _heli getVariable ["fza_comms_rts_" + _seat, [COMMS_VHF, COMMS_FM1] select (_seat == "cpg")];
[COMMS_VHF, _radio] select (_radio in [COMMS_VHF, COMMS_UHF, COMMS_FM1, COMMS_FM2])
