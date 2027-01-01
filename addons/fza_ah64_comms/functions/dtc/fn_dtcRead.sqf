/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_dtcRead

Description:
    Checks the communications part of a DTC (fza_dms_fnc_dtcFromJson). It can come from a file or text anyone has
    edited, so whatever isn't valid is left out, and the aircraft has what it starts with there.

    {"callSigns":false,
     "members":[{"callSign":"GUN13", "id":"1C", "name":"ACFT 3"}, ...100],
     "suffixes":["COMMANDER", ...99],
     "presets":[{"unit":"1-1 ARB", "callSign":"H8E", "vhf":130.5, "uhf":300, "fm1":43.075, "fm2":51, "primary":2,
                 "net":{"auto":1, "ack":true, "retries":2,
                        "members":[{"slot":0, "callSign":"GUN13", "team":true, "pri":true}, ...15]}}, 0, ...10],
     "presetDir":[as in presets, ...60]}

    Everything is optional. The presets are the ten on the COM page, of which the first eight can have a net. One with
    "net":0 has none, and only the first four have one without saying. Its open slots are filled with what "auto" says: 0
    nothing, 1 everyone, 2 to 4 A to C company. FM2 is the same as FM1 unless it says otherwise. A
    member is in the team unless it says not, and primary while there is room. "callSigns" makes each aircraft that loads
    it take the call sign it has for that aircraft's subscriber ID.

Parameters:
    _comm - That part, as a hashmap

Returns:
    Array - [use its call signs, presets, each as in fza_comms_presetDir, preset directory, members, as fza_comms_planned,
    names, as fza_comms_names, suffixes, as fza_comms_suffixes], [] when the DTC has no such part

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_comm"];

if (isNil "_comm" || {!(_comm isEqualType createHashMap)}) exitWith {[]};

// Checked here, as params logs an error for each value of the wrong type
private _get = {
    params ["_map", "_key", "_default"];
    private _value = _map get _key;
    if (isNil "_value" || {!(_value isEqualType _default)}) then {_default} else {_value}
};
private _callSignOf = {
    private _name = [_this, "callSign", ""] call _get;
    if ((toUpperANSI _name) regexMatch "[A-Z0-9]{3,5}") then {toUpperANSI _name} else {""}
};
private _idOf = {
    private _id = toUpperANSI ([_this, "id", ""] call _get);
    [_id, ""] select !(_id in (call fza_comms_fnc_subscriberIds))
};

private _textOf = {
    params ["_text", "_length"];
    trim (((toUpperANSI _text) regexReplace ["[^A-Z0-9 ./-]", ""]) select [0, _length])
};

private _members = [];
private _names = [];
private _addMember = {
    params ["_callSign", "_id"];
    if (_callSign == "" || {count _members >= PLANNED_MEMBERS} || {_members findIf {(_x # 0) == _callSign} != -1}) exitWith {};
    _members pushBack [_callSign, _id];
};
{
    if !(_x isEqualType createHashMap) then {continue};
    private _callSign = _x call _callSignOf;
    private _name = [[_x, "name", ""] call _get, SUFFIX_LENGTH] call _textOf;
    private _count = count _members;
    [_callSign, _x call _idOf] call _addMember;
    if (_name != "" && {count _members > _count}) then {_names pushBack [objNull, _callSign, _members # _count # 1, _name]};
} forEach ([_comm, "members", []] call _get);

private _netOf = {
    if (([_this, "net", 1] call _get) == 0) exitWith {[false]};
    private _raw = [_this, "net", createHashMap] call _get;
    if (_raw isEqualTo createHashMap) exitWith {[]};
    private _slots = [];
    private _roles = [];
    {
        if !(_x isEqualType createHashMap) then {continue};
        private _slot = [_x, "slot", -1] call _get;
        private _callSign = _x call _callSignOf;
        if (_callSign == "" || {_slot < 0} || {_slot >= NET_SLOTS} || {_slot != floor _slot}) then {continue};
        if (_slots findIf {(_x # 0) == _slot || {(_x # 2) == _callSign}} != -1) then {continue};
        [_callSign, ""] call _addMember;
        private _id = (_members param [_members findIf {(_x # 0) == _callSign}, []]) param [1, ""];
        _slots pushBack [_slot, objNull, _callSign, _id];
        private _primary = PRI_AUTO;
        if ([_x, "pri", false] call _get) then {_primary = PRI_ON};
        if !([_x, "pri", true] call _get) then {_primary = PRI_OFF};
        private _team = [_x, "team", true] call _get;
        if (!_team || {_primary != PRI_AUTO}) then {_roles pushBack [objNull, _callSign, _id, _team, _primary]};
    } forEach ([_raw, "members", []] call _get);
    [
        true,
        _slots,
        ((round ([_raw, "auto", NET_FILL_NONE] call _get)) max NET_FILL_NONE) min NET_FILL_LAST,
        _roles,
        [[_raw, "ack", true] call _get, ((round ([_raw, "retries", 2] call _get)) max 0) min 2]
    ]
};

private _presetOf = {
    params ["_raw", "_canHaveNet"];
    if !(_raw isEqualType createHashMap) exitWith {[[], []]};
    private _set = [];
    private _unit = [[_raw, "unit", ""] call _get, UNIT_LENGTH] call _textOf;
    if (_unit != "") then {_set pushBack [PRESET_UNIT, _unit]};
    private _callSign = _raw call _callSignOf;
    if (_callSign != "") then {_set pushBack [PRESET_CALLSIGN, _callSign]};
    {
        _x params ["_key", "_field", "_radio"];
        private _frequency = [([_raw, _key, 0] call _get) toFixed 3, _radio] call fza_comms_fnc_frequency;
        if (_frequency > 0) then {_set pushBack [_field, _frequency]};
    } forEach [["vhf", PRESET_VHF, COMMS_VHF], ["uhf", PRESET_UHF, COMMS_UHF], ["fm1", PRESET_FM1, COMMS_FM1], ["fm2", PRESET_FM2, COMMS_FM2]];
    private _primary = [_raw, "primary", -1] call _get;
    if (_primary in [COMMS_VHF, COMMS_UHF, COMMS_FM1, COMMS_FM2]) then {_set pushBack [PRESET_PRIMARY, _primary]};
    [_set, if (_canHaveNet) then {_raw call _netOf} else {[]}]
};
private _rawPresets = [_comm, "presets", []] call _get;
private _rawDirectory = [_comm, "presetDir", []] call _get;
private _presets = [];
private _directory = [];
for "_i" from 1 to PRESET_COUNT do {_presets pushBack ([_rawPresets param [_i - 1, 0], _i <= NET_COUNT] call _presetOf)};
for "_i" from 1 to PRESET_ITEMS do {_directory pushBack ([_rawDirectory param [_i - 1, 0], true] call _presetOf)};

private _suffixes = (([_comm, "suffixes", []] call _get) select [0, SUFFIX_COUNT]) apply {
    if (isNil "_x" || {!(_x isEqualType "")}) then {""} else {[_x, SUFFIX_LENGTH] call _textOf}
};
if (_suffixes findIf {_x != ""} == -1) then {_suffixes = []};

[[_comm, "callSigns", false] call _get, _presets, _directory, _members, _names, _suffixes]
