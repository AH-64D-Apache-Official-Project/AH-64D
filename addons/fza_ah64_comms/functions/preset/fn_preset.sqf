/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_preset

Description:
    One of the aircraft's ten presets, with what the crew or the DTC has set in it over what it starts with.

Parameters:
    _heli   - The helicopter
    _preset - 1 to 10

Returns:
    Array of [unit ID, call sign, VHF, UHF, FM1 and FM2 frequency in MHz, primary radio, net number]

Examples:
    --- Code
    [_heli, 1] call fza_comms_fnc_preset
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_preset"];

private _values = [[_heli, _preset] call fza_comms_fnc_presetDefault, _heli getVariable ["fza_comms_preset_" + str _preset, []]] call fza_comms_fnc_presetValues;
_values set [PRESET_NET, [COMMS_NET_NONE, _preset] select (_preset <= NET_COUNT && {(_values # PRESET_NET) != COMMS_NET_NONE})];
_values
