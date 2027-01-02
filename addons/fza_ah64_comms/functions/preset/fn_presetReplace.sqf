/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_presetReplace

Description:
    Puts a preset of the DTC's preset directory in place of one of the ten on the COM page, its net and members with it.
    The ninth and tenth there are for voice only, so it loses its net there. A frequency the DTC leaves blank is what the
    preset replaced started with. A radio on that one keeps its frequency, but is on no preset and no net. Done by one
    machine, the one the aircraft is local to.

Parameters:
    _heli   - The helicopter
    _item   - The preset directory's, 1 to 60
    _preset - The one it replaces, 1 to 10

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 12, 3] call fza_comms_fnc_presetReplace
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_item", "_preset"];

if (isNull _heli || {_preset < 1} || {_preset > PRESET_COUNT}) exitWith {};
if (!local _heli) exitWith {["fza_comms_presetReplace", _this, _heli] call CBA_fnc_targetEvent};
private _values = [_heli, _item] call fza_comms_fnc_presetItem;
if (_values isEqualTo []) exitWith {};
private _tuned = [COMMS_VHF, COMMS_UHF, COMMS_FM1, COMMS_FM2] apply {[_heli, _x] call fza_comms_fnc_radio};

((_heli getVariable ["fza_comms_presetDir", []]) # (_item - 1)) params ["_set", "_net"];
_set = _set select {!((_x # 0) in [PRESET_UNIT, PRESET_CALLSIGN, PRESET_PRIMARY])};
{_set pushBack [_x, _values # _x]} forEach [PRESET_UNIT, PRESET_CALLSIGN, PRESET_PRIMARY, PRESET_NET];
_heli setVariable ["fza_comms_preset_" + str _preset, _set, true];
if (_preset <= NET_COUNT) then {[_heli, _preset, _net] call fza_comms_fnc_netLoad};

{
    private _now = _x;
    private _new = _now apply {
        if ((_x # TUNE_PRESET) != _preset) then {_x} else {[_x # TUNE_FREQ, _x # TUNE_NAME, COMMS_PRESET_NONE, COMMS_NET_NONE]}
    };
    if (_new isNotEqualTo _now) then {[_heli, "fza_comms_radio_" + str _forEachIndex, _new] call fza_fnc_updateNetworkGlobal};
} forEach _tuned;
[_heli] call fza_comms_fnc_ufdUpdate;
