/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_dtcLoad

Description:
    Loads the communications part of a DTC: the ten presets on the COM page with their nets, the preset directory and the
    planned members. What the DTC leaves blank goes back to what the aircraft starts with. Radios on a preset go to what it
    now holds.

    The aircraft keeps its subscriber ID and its call sign, so aircraft can share a DTC. Only a DTC that says its call
    signs are to be used changes the call sign, to the one it has for that ID.

Parameters:
    _heli - The helicopter
    _comm - From fza_comms_fnc_dtcRead, [] does nothing

Returns:
    Nothing

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", ["_comm", [], [[]]]];

if (isNull _heli || {_comm isEqualTo []}) exitWith {};
_comm params [["_callSigns", false, [false]], ["_presets", [], [[]]], ["_directory", [], [[]]], ["_members", [], [[]]], ["_names", [], [[]]], ["_suffixes", [], [[]]]];

private _share = {
    params ["_name", "_value", "_default"];
    if ((_heli getVariable [_name, _default]) isNotEqualTo _value) then {_heli setVariable [_name, _value, true]};
};
private _blank = _directory findIf {_x isNotEqualTo [[], []]} == -1;
["fza_comms_presetDir", [+_directory, []] select _blank, []] call _share;
["fza_comms_planned", +_members, []] call _share;
["fza_comms_callSigns", _callSigns, false] call _share;
["fza_comms_names", +_names, []] call _share;
["fza_comms_suffixes", +_suffixes, []] call _share;

for "_i" from 1 to PRESET_COUNT do {
    (_presets param [_i - 1, [[], []]]) params ["_set", "_net"];
    _set = +_set;
    private _first = _i <= NET_FILL_LAST;
    private _on = _net param [0, _first];
    if (_on isNotEqualTo _first) then {_set pushBack [PRESET_NET, [COMMS_NET_NONE, 1] select _on]};
    ["fza_comms_preset_" + str _i, _set, []] call _share;
    if (_i <= NET_COUNT) then {[_heli, _i, _net] call fza_comms_fnc_netLoad};
};

for "_radio" from 0 to COMMS_RADIO_COUNT - 1 do {
    private _now = ([_heli, _radio] call fza_comms_fnc_radio) # 0;
    private _preset = _now # TUNE_PRESET;
    if (_preset < 1 || {_preset > PRESET_COUNT}) then {continue};
    private _new = [_heli, _radio, _preset] call fza_comms_fnc_presetTuning;
    // One nobody has tuned stays that way, so FM2 stays with the aircraft's company
    if (_new isNotEqualTo _now) then {[_heli, _radio, _new] call fza_comms_fnc_tune} else {[_heli, _radio] call fza_comms_fnc_acreTune};
};

private _planned = [_heli] call fza_comms_fnc_memberPlanned;
if (_planned != "") then {["fza_comms_request", [_heli, _planned, SOURCE_DTC, clientOwner]] call CBA_fnc_serverEvent};
