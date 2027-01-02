/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_tune

Description:
    Tunes one of the aircraft's radios. What it was on becomes its last frequency.

Parameters:
    _heli   - The helicopter
    _radio  - 0 VHF, 1 UHF, 2 FM1, 3 FM2
    _tuning - [frequency in MHz, call sign, preset or 0, net number or 0]

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 0, [127.5, "", 0, 0]] call fza_comms_fnc_tune
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_radio", "_tuning"];

([_heli, _radio] call fza_comms_fnc_radio) params ["_current", "_last"];
if ((_current # TUNE_FREQ) != (_tuning # TUNE_FREQ)) then {_last = _current};
[_heli, "fza_comms_radio_" + str _radio, [_tuning, _last]] call fza_fnc_updateNetworkGlobal;
[_heli, _radio] call fza_comms_fnc_acreTune;
[_heli] call fza_comms_fnc_ufdUpdate;
