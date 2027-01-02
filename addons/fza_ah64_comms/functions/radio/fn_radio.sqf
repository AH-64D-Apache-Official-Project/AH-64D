/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_radio

Description:
    What one of the aircraft's radios is tuned to now and was tuned to before. Until the crew tunes it, it is on the
    preset it starts on (fza_comms_fnc_startPreset), with the next one as its last.

Parameters:
    _heli  - The helicopter
    _radio - 0 VHF, 1 UHF, 2 FM1, 3 FM2

Returns:
    Array - [current, last], each [frequency in MHz, call sign, preset or 0, net number or 0]

Examples:
    --- Code
    [_heli, 0] call fza_comms_fnc_radio
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_radio"];

private _state = _heli getVariable ["fza_comms_radio_" + str _radio, []];
if (_state isEqualType [] && {count _state == 2}) exitWith {+_state};
private _preset = [_heli, _radio] call fza_comms_fnc_startPreset;
[
    [_heli, _radio, _preset] call fza_comms_fnc_presetTuning,
    [_heli, _radio, _preset + 1] call fza_comms_fnc_presetTuning
]
