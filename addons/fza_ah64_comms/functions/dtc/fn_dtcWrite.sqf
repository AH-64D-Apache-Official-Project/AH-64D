/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_dtcWrite

Description:
    The communications part of a DTC, as fza_comms_fnc_dtcRead takes it, of what an aircraft holds now or of a DTC
    already read. The aircraft's own call sign and subscriber ID are in it only if its crew or a DTC chose them.

Parameters:
    _heli - The helicopter
    _comm - What fza_comms_fnc_dtcRead gave, [] for what the aircraft holds now (default: [])

Returns:
    Hashmap

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", ["_comm", [], [[]]]];

if (_comm isEqualTo []) then {
    ([_heli] call fza_comms_fnc_member) params ["_callSign", "_id", "_source"];
    private _presets = [];
    for "_i" from 1 to PRESET_COUNT do {
        private _set = _heli getVariable ["fza_comms_preset_" + str _i, []];
        private _number = ([_heli, _i] call fza_comms_fnc_preset) # PRESET_NET;
        private _net = [[], [false]] select (_i <= NET_FILL_LAST);
        if (_number != COMMS_NET_NONE) then {
            _net = [
                true,
                _heli getVariable ["fza_comms_netSlots_" + str _number, []],
                _heli getVariable ["fza_comms_netAuto_" + str _number, NET_FILL_START(_number)],
                _heli getVariable ["fza_comms_netRoles_" + str _number, []],
                [_heli, _number] call fza_comms_fnc_netModem
            ];
            if (_i <= NET_FILL_LAST && {_net isEqualTo [true, [], _i, [], [true, 2]]}) then {_net = []};
        };
        _presets pushBack [_set select {(_x # 0) != PRESET_NET}, _net];
    };
    _comm = [
        ["", _callSign] select (_source != SOURCE_AUTO),
        ["", _id] select (_source != SOURCE_AUTO),
        _presets,
        _heli getVariable ["fza_comms_presetDir", []],
        +(_heli getVariable ["fza_comms_planned", []]),
        _heli getVariable ["fza_comms_names", []],
        _heli getVariable ["fza_comms_suffixes", []]
    ];
};
_comm params [["_callSign", "", [""]], ["_id", "", [""]], ["_presets", [], [[]]], ["_directory", [], [[]]], ["_members", [], [[]]], ["_names", [], [[]]], ["_suffixes", [], [[]]]];
_members = +_members;

// A member's call sign as it is now, for one put in by aircraft
private _nameOf = {
    params ["_member", "_callSign"];
    if (isNull _member) exitWith {_callSign};
    ([_member] call fza_comms_fnc_member) # MEMBER_CALLSIGN
};
private _netOf = {
    params ["_net"];
    _net params ["", "_slots", "_auto", "_roles", "_modem"];
    createHashMapFromArray [
        ["auto", _auto],
        ["ack", _modem # 0],
        ["retries", _modem # 1],
        ["members", _slots apply {
            _x params ["_slot", "_member", "_callSign", "_id"];
            private _name = [_member, _callSign] call _nameOf;
            if (_members findIf {(_x # 0) == _name} == -1) then {_members pushBack [_name, _id]};
            private _entry = createHashMapFromArray [["slot", _slot], ["callSign", _name]];
            ([_roles, _member, _callSign] call fza_comms_fnc_netRole) params ["_team", "_primary"];
            if (!_team) then {_entry set ["team", false]};
            if (_primary != PRI_AUTO) then {_entry set ["pri", _primary == PRI_ON]};
            _entry
        }]
    ]
};
private _keys = ["unit", "callSign", "vhf", "uhf", "fm1", "fm2", "primary"];
private _itemOf = {
    _x params ["_set", "_net"];
    private _entry = createHashMapFromArray (_set apply {[_keys # (_x # 0), _x # 1]});
    if (_net isNotEqualTo []) then {_entry set ["net", if (_net # 0) then {[_net] call _netOf} else {0}]};
    [_entry, 0] select (count _entry == 0)
};
private _items = _presets apply _itemOf;
private _directoryItems = _directory apply _itemOf;
_names = _names apply {
    _x params ["_member", "_callSign", "_suffix"];
    _callSign = [_member, _callSign] call _nameOf;
    if (_members findIf {(_x # 0) == _callSign} == -1) then {_members pushBack [_callSign, ([_member] call fza_comms_fnc_member) # MEMBER_ID]};
    [_callSign, _suffix]
};

createHashMapFromArray [
    ["callSign", _callSign],
    ["id", _id],
    ["members", _members apply {
        _x params ["_callSign", "_id"];
        private _entry = createHashMapFromArray [["callSign", _callSign], ["id", _id]];
        private _at = _names findIf {(_x # 0) == _callSign};
        if (_at != -1) then {_entry set ["name", _names # _at # 1]};
        _entry
    }],
    ["suffixes", +_suffixes],
    ["presets", _items],
    ["presetDir", _directoryItems]
]
