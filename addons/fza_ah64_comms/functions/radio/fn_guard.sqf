/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_guard

Description:
    Tunes a radio to its guard frequency, or back from it. UHF guard is also selected to transmit on.

Parameters:
    _heli  - The helicopter
    _radio - 0 VHF, 1 UHF

Returns:
    Nothing

Examples:
    --- Code
    [_heli, COMMS_UHF] call fza_comms_fnc_guard
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_radio"];

private _guard = [COMMS_GUARD_VHF, COMMS_GUARD_UHF] # _radio;
if ((([_heli, _radio] call fza_comms_fnc_radio) # 0 # TUNE_FREQ) == _guard) exitWith {[_heli, _radio] call fza_comms_fnc_last};
[_heli, _radio, [_guard, "GUARD", COMMS_PRESET_NONE, COMMS_NET_NONE]] call fza_comms_fnc_tune;
if (_radio == COMMS_UHF) then {[_heli, COMMS_UHF] call fza_comms_fnc_rtsSelect};
