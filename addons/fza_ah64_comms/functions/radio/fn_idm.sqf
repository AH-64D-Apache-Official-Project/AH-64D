/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_idm

Description:
    The radio a crew station's data goes out on. Both start on FM1, the battalion's net.

Parameters:
    _heli - The helicopter
    _seat - "plt" or "cpg" (default: the player's)

Returns:
    Number - 0 VHF, 1 UHF, 2 FM1, 3 FM2

Examples:
    --- Code
    [_heli] call fza_comms_fnc_idm
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_seat"];

if (isNil "_seat") then {_seat = [_heli] call fza_fnc_getSeat};
if (isNil "_seat") exitWith {COMMS_FM1};
private _radio = _heli getVariable ["fza_comms_idm_" + _seat, COMMS_FM1];
[COMMS_FM1, _radio] select (_radio in [COMMS_VHF, COMMS_UHF, COMMS_FM1, COMMS_FM2])
