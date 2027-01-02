/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_presetTuning

Description:
    What a radio is tuned to by a preset.

Parameters:
    _heli   - The helicopter
    _radio  - 0 VHF, 1 UHF, 2 FM1, 3 FM2
    _preset - 1 to 10

Returns:
    Array - [frequency in MHz, call sign, preset, net number or 0]

Examples:
    --- Code
    [_heli, 0, 1] call fza_comms_fnc_presetTuning
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_radio", "_preset"];

private _values = [_heli, _preset] call fza_comms_fnc_preset;
[_values # (PRESET_VHF + _radio), _values # PRESET_CALLSIGN, _preset, _values # PRESET_NET]
