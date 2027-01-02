/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_pageNETDraw

Description:
    Draws the NET page of a preset: the net's members, EDIT, MODEM and the member directory.

Parameters:
    _heli     - The helicopter
    _mpdIndex - 0 left, 1 right
    _state    - The page's state

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 0, _state] call fza_mpd_fnc_pageNETDraw
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_mpd\headers\mfdConstants.h"
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_mpdIndex", "_state"];

if (diag_tickTime < (_state getOrDefault ["nextDraw", 0])) exitWith {};
_state set ["nextDraw", diag_tickTime + COMMS_DRAW_INTERVAL];

private _sub = _state get "sub";
private _preset = _state get "preset";
private _replacing = _sub == NET_SUB_DIR && {_state get "store" == 1};
private _values = [_heli, _preset] call fza_comms_fnc_preset;
private _net = _values # PRESET_NET;
private _members = [_heli, _net] call fza_comms_fnc_net;
private _directory = [_heli] call fza_comms_fnc_directory;

// The selected member is followed as the net changes around it. One just put in can take a moment to be there
private _slot = _state get "slot";
private _chosen = _state getOrDefault ["chosen", []];
if (_slot != -1 && {_chosen isNotEqualTo []}) then {
    private _at = _members findIf {_x isNotEqualTo [] && {[_x # NET_HELI, _x # NET_CALLSIGN] isEqualTo _chosen}};
    if (_at != -1) then {_state set ["chosenBy", 0]};
    if (_at != -1 || {diag_tickTime > (_state getOrDefault ["chosenBy", 0])}) then {_slot = _at};
    _state set ["slot", _slot];
};
private _member = _members param [_slot, []];
if (_slot == -1) then {_member = []};

private _cells = createHashMap;
private _selected = 0;
private _pages = 1;
private _page = 0;
private _team = false;
private _primary = false;
private _option = 0;
private _search = "";
private _noMatch = false;
private _wanted = _state getOrDefault ["member", []];
private _review = ["", "", "", ""];

if (_sub == NET_SUB_MEMBERS || _replacing) then {
    _pages = ceil (NET_SLOTS / NET_PAGE_CELLS);
    _page = ((_state get "pageNumber") max 0) min (_pages - 1);
    for "_i" from 0 to NET_PAGE_CELLS - 1 do {
        private _index = _page * NET_PAGE_CELLS + _i;
        private _cell = _i + ([1, 2] select (_i > 4));
        if (_index >= NET_SLOTS) then {continue};
        if (_index == _slot && {!_replacing}) then {_selected = _cell};
        private _each = _members param [_index, []];
        // STORE REPLACE can go to any of them, an open one too
        if (_each isEqualTo []) then {
            if (_replacing) then {_cells set [_cell, ["", "", 2]]};
            continue;
        };
        _each params ["_aircraft", "_callSign", "_id", "_inTeam", "_isPrimary"];
        private _crew = [];
        {if (!isNull _aircraft && {(_x # DIR_HELI) == _aircraft}) exitWith {_crew = _x # DIR_CREW}} forEach _directory;
        private _name = [_heli, _aircraft, _callSign, _id, _crew] call fza_comms_fnc_memberName;
        _cells set [_cell, ([_callSign, _name, _id, _inTeam, _isPrimary] call fza_comms_fnc_mpdMember) + [[BOOLTONUM(isNull _aircraft), 2] select _replacing]];
    };
    _team = _member isNotEqualTo [] && {(_member # NET_ID) != ""};
    _primary = _team && {(_member # NET_PRI) || {({_x param [NET_PRI, false]} count _members) < NET_PRI_MAX}};
};

if (_sub == NET_SUB_DIR && !_replacing) then {
    _search = _state get "search";
    _directory = [_heli] call fza_comms_fnc_memberDir;
    private _found = _directory select {
        _search == "" || {_search in (_x # DIR_CALLSIGN)} || {_search in ((([_heli] + (_x select [DIR_HELI, 3])) + [[], SUFFIX_LENGTH]) call fza_comms_fnc_memberName)} || {((_x # DIR_CREW) findIf {_search in toUpperANSI _x}) != -1}
    };
    _pages = (ceil (count _found / DIR_PAGE_CELLS)) max 1;
    _page = ((_state get "pageNumber") max 0) min (_pages - 1);
    private _at = _directory findIf {(_x select [0, 2]) isEqualTo _wanted};
    _team = _at != -1;
    if (_team) then {
        (_directory # _at) params ["_aircraft", "_callSign", "_id", "_crew"];
        private _three = {[_this, 3, 0, false] call CBA_fnc_formatNumber};
        _review = [
            trim format ["%1 %2", _callSign, [_heli, _aircraft, _callSign, _id, _crew, SUFFIX_LENGTH] call fza_comms_fnc_memberName],
            format ["LB: %1  TOTAL: %2  ID: %3", [_id] call fza_comms_fnc_mpdId, (count _directory) call _three, (_at + 1) call _three],
            (toUpperANSI (_crew param [0, ""])) select [0, REVIEW_LENGTH],
            (toUpperANSI (_crew param [1, ""])) select [0, REVIEW_LENGTH]
        ];
    };
    // ADD needs an open place
    _primary = _net != COMMS_NET_NONE && {!([] in _members)};
    private _shown = [];
    for "_i" from 0 to DIR_PAGE_CELLS - 1 do {
        private _each = _found param [_page * DIR_PAGE_CELLS + _i, []];
        _shown pushBack (_each select [0, 2]);
        if (_each isEqualTo []) then {continue};
        _each params ["_aircraft", "_callSign", "_id", "_crew"];
        private _cell = _i + ([1, 3] select (_i > 3));
        if ((_each select [0, 2]) isEqualTo _wanted) then {_selected = _cell};
        // What it is in this net, blank while it isn't in it
        private _inNet = _members param [_members findIf {_x isNotEqualTo [] && {(_x select [NET_HELI, 2]) isEqualTo [_aircraft, _callSign]}}, []];
        private _name = [_heli, _aircraft, _callSign, _id, _crew] call fza_comms_fnc_memberName;
        _cells set [_cell, ([_callSign, _name, _id, _inNet param [NET_TEAM, false], _inNet param [NET_PRI, false]] call fza_comms_fnc_mpdMember) + [BOOLTONUM(isNull _aircraft)]];
    };
    _state set ["shown", _shown];
    _noMatch = _found isEqualTo [] && {_search != ""};
};
if (_sub == NET_SUB_SUFFIX) then {
    private _suffix = _state get "suffix";
    _pages = ceil (SUFFIX_COUNT / SUFFIX_PAGE_CELLS);
    _page = ((_state get "pageNumber") max 0) min (_pages - 1);
    for "_i" from 1 to SUFFIX_PAGE_CELLS do {
        private _number = _page * SUFFIX_PAGE_CELLS + _i;
        if (_number > SUFFIX_COUNT) then {continue};
        if (_number == _suffix) then {_selected = _i};
        _cells set [_i, [trim format ["%1 %2", [str _number, 2, true] call fza_fnc_padString, [_heli, _number] call fza_comms_fnc_suffix]]];
    };
    _team = _suffix != 0 && {_member isNotEqualTo []};
};
_state set ["pageNumber", _page];
if (_replacing) then {
    private _at = _directory findIf {(_x select [0, 2]) isEqualTo _wanted};
    private _crew = if (_at == -1) then {[]} else {_directory # _at # DIR_CREW};
    private _id = if (_at == -1) then {""} else {_directory # _at # DIR_ID};
    _review = [
        ([_values # PRESET_UNIT, 9, true] call fza_fnc_padString) + "L" + str _net,
        _wanted param [1, ""],
        [_heli, _wanted param [0, objNull], _wanted param [1, ""], _id, _crew, REPLACE_LENGTH] call fza_comms_fnc_memberName,
        "LB: " + ([_id] call fza_comms_fnc_mpdId)
    ];
};

switch (_sub) do {
    case NET_SUB_EDIT: {
        _cells set [1, ["", _values # PRESET_UNIT]];
        _cells set [2, ["", _values # PRESET_CALLSIGN]];
        _cells set [3, ["", (_values # PRESET_VHF) toFixed 3]];
        _cells set [4, ["", (_values # PRESET_UHF) toFixed 3]];
        _cells set [5, ["", (_values # PRESET_FM1) toFixed 3]];
        _cells set [11, ["", (_values # PRESET_FM2) toFixed 3]];
        _cells set [6, ["", [str _net, "NONE"] select (_net == COMMS_NET_NONE)]];
        _selected = [0, 12] select (_slot != -1 && {_net != COMMS_NET_NONE});
        _team = _member isNotEqualTo [];
        _cells set [7, ["", _member param [NET_CALLSIGN, "?"]]];
        private _id = _member param [NET_ID, ""];
        _cells set [8, ["", [_id, "?"] select (_id == "")]];
        if (_team) then {
            private _at = _directory findIf {!isNull (_x # DIR_HELI) && {(_x # DIR_HELI) == (_member # NET_HELI)}};
            private _crew = if (_at == -1) then {[]} else {_directory # _at # DIR_CREW};
            _primary = _id != "";
            _cells set [9, [trim format ["%1 %2", _member # NET_CALLSIGN, [_heli, _member # NET_HELI, _member # NET_CALLSIGN, _id, _crew] call fza_comms_fnc_memberName], _id]];
        };
    };
    case NET_SUB_MODEM: {
        ([_heli, _net] call fza_comms_fnc_netModem) params ["_ack", "_retries"];
        _cells set [3, ["", str _retries]];
        _option = 3 - _retries;
        _heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_COM_ACK), BOOLTONUM _ack];
    };
};

[_heli, _mpdIndex, _cells, _selected] call fza_comms_fnc_mpdCells;
[_heli, _mpdIndex, [_preset, 0] select (_sub in [NET_SUB_DIR, NET_SUB_SUFFIX]), _state] call fza_comms_fnc_mpdPreset;
if (_sub == NET_SUB_DIR) then {
    {_heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_COM_WINDOW + _forEachIndex), _x]} forEach _review;
};
_heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_COM_SEARCH), _search select [0, SEARCH_SHOWN]];
_heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_COM_PAGE), format ["%1/%2", _page + 1, _pages]];
{_heli setUserMFDValue [MFD_INDEX_OFFSET(_x # 0), _x # 1]} forEach [
    [MFD_IND_COM_SUBPAGE, _sub],
    [MFD_IND_COM_OPTIONS, _state get "options"],
    [MFD_IND_COM_OPTION, _option],
    [MFD_IND_COM_TEAM, BOOLTONUM _team],
    [MFD_IND_COM_PRI, BOOLTONUM _primary],
    [MFD_IND_COM_PAGED, BOOLTONUM(_pages > 1)],
    [MFD_IND_COM_STORE, BOOLTONUM _replacing],
    [MFD_IND_COM_SEARCH, count _search min SEARCH_SHOWN],
    [MFD_IND_COM_NO_MATCH, BOOLTONUM _noMatch],
    [MFD_IND_COM_ASSIGNED, BOOLTONUM(_net != COMMS_NET_NONE)]
];
