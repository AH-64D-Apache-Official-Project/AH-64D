/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_presetDefault

Description:
    What a preset holds before anyone has changed it: the battalion, its three companies and the units around them, with
    FM frequencies the ground forces are on (fza_comms_fnc_presetFm). VHF and UHF are the side's own, the same for each of its aircraft.

Parameters:
    _heli   - The helicopter
    _preset - 1 to 10

Returns:
    Array - see fza_comms_fnc_preset

Examples:
    --- Code
    [_heli, 1] call fza_comms_fnc_presetDefault
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_preset"];

private _side = ((([_heli] call fza_comms_fnc_side) call BIS_fnc_sideID) max 0) min 3;
private _fm = (_heli getVariable ["fza_comms_presetFm", []]) param [_preset - 1, 0];
if (_fm <= 0) then {_fm = [_heli, _preset] call fza_comms_fnc_presetFm};

[
    PRESET_UNITS # (_preset - 1),
    PRESET_CALLSIGNS # (_preset - 1),
    130 + 5 * _side + 0.5 * (_preset - 1),
    300 + 10 * _side + _preset - 1,
    _fm,
    _fm,
    COMMS_FM1,
    [COMMS_NET_NONE, _preset] select (_preset <= NET_FILL_LAST)
]
