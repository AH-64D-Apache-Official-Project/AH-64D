/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_pageCOMDraw

Description:
    Draws the COM page: the ten presets, MAN and UTIL.

Parameters:
    _heli     - The helicopter
    _mpdIndex - 0 left, 1 right
    _state    - The page's state

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 0, _state] call fza_mpd_fnc_pageCOMDraw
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
private _preset = [0, _state get "preset"] select (_sub == COM_SUB_PRESETS);
private _replacing = _sub == COM_SUB_DIR && {_state get "store" == 1};
private _item = [0, _state get "item"] select (_sub == COM_SUB_DIR);
private _selected = [_preset, _preset + 1] select (_preset > 5);
private _tuned = [COMMS_VHF, COMMS_UHF, COMMS_FM1, COMMS_FM2] apply {([_heli, _x] call fza_comms_fnc_radio) # 0};
private _cells = createHashMap;
private _pages = PRESET_ITEMS / PRESET_PAGE_CELLS;
private _noMatch = false;
private _name = {
    params ["_unit", "_net"];
    ([_unit, 10, true] call fza_fnc_padString) + _net
};
switch (true) do {
    // REPLACE's places are the presets too: one with a net only takes it along to those that can have one
    case (_sub == COM_SUB_PRESETS || _replacing): {
        private _hasNet = _replacing && {(([_heli, _item] call fza_comms_fnc_presetItem) param [PRESET_NET, COMMS_NET_NONE]) != COMMS_NET_NONE};
        for "_i" from 1 to PRESET_COUNT do {
            private _values = [_heli, _i] call fza_comms_fnc_preset;
            private _net = _values # PRESET_NET;
            private _radios = COMMS_RADIO_LETTERS select {((_tuned # (COMMS_RADIO_LETTERS find _x)) # TUNE_PRESET) == _i};
            _cells set [[_i, _i + 1] select (_i > 5), [
                [_values # PRESET_UNIT, ["L" + str _net, ""] select (_net == COMMS_NET_NONE)] call _name,
                _radios joinString " ",
                [0, [2, 3] select (_hasNet && {_i > NET_COUNT})] select _replacing
            ]];
        };
    };
    case (_sub == COM_SUB_DIR): {
        private _search = _state get "search";
        private _items = [];
        private _first = PRESET_PAGE_CELLS * (_state get "pageNumber");
        if (_search == "") then {
            for "_i" from 1 to PRESET_PAGE_CELLS do {_items pushBack (_first + _i)};
        } else {
            for "_i" from 1 to PRESET_ITEMS do {
                private _values = [_heli, _i] call fza_comms_fnc_presetItem;
                if (_search in (_values param [PRESET_UNIT, ""]) || {_search in (_values param [PRESET_CALLSIGN, ""])}) then {_items pushBack _i};
            };
            _pages = (ceil (count _items / PRESET_PAGE_CELLS)) max 1;
            _items = _items select [_first, PRESET_PAGE_CELLS];
            _noMatch = _items isEqualTo [];
        };
        {
            private _values = [_heli, _x] call fza_comms_fnc_presetItem;
            if (_values isEqualTo []) then {_items set [_forEachIndex, 0]; continue};
            private _cell = _forEachIndex + ([1, 2] select (_forEachIndex > 4));
            if (_x == _item) then {_selected = _cell};
            _cells set [_cell, [_values # PRESET_UNIT, _values # PRESET_CALLSIGN]];
        } forEach _items;
        _state set ["shown", _items];
    };
    case (_sub == COM_SUB_MAN): {
        {_cells set [7 + _forEachIndex, ["", (_x # TUNE_FREQ) toFixed 3]]} forEach _tuned;
    };
    case (_sub == COM_SUB_UTIL): {
        private _power = _heli getVariable ["fza_comms_fm1Power", COMMS_FM1_NORM];
        _cells set [11, ["", ["LOW", "NORM", "HIGH", "OFF"] param [_power, "NORM"]]];
        _heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_COM_OPTION), [3, 2, 1, 4] param [_power, 2]];
    };
};

[_heli, _mpdIndex, _cells, _selected] call fza_comms_fnc_mpdCells;
private _shown = if (_item == 0) then {[]} else {[_heli, _item] call fza_comms_fnc_presetItem};
[_heli, _mpdIndex, _preset max ([1, 0] select (_shown isEqualTo [])), _state, _shown] call fza_comms_fnc_mpdPreset;
_heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_COM_MEMBERS), format ["%1 MEMBERS", _shown param [ITEM_MEMBERS, 0]]];
_heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_COM_PAGE), format ["%1/%2", (_state get "pageNumber") + 1, _pages]];
private _search = [_state get "search", ""] select (_sub != COM_SUB_DIR || _replacing);
_heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_COM_SEARCH), _search select [0, SEARCH_SHOWN]];
_state set ["pages", _pages];
{_heli setUserMFDValue [MFD_INDEX_OFFSET(_x # 0), _x # 1]} forEach [
    [MFD_IND_COM_SUBPAGE, _sub],
    [MFD_IND_COM_OPTIONS, _state get "options"],
    [MFD_IND_COM_PRESET_DIR, BOOLTONUM((_heli getVariable ["fza_comms_presetDir", []]) isNotEqualTo [])],
    [MFD_IND_COM_TEAM, BOOLTONUM(_shown isNotEqualTo [])],
    [MFD_IND_COM_STORE, BOOLTONUM _replacing],
    [MFD_IND_COM_PAGED, BOOLTONUM(_pages > 1 && !_replacing)],
    [MFD_IND_COM_SEARCH, count _search min SEARCH_SHOWN],
    [MFD_IND_COM_NO_MATCH, BOOLTONUM _noMatch],
    [MFD_IND_COM_GUARD_VHF, BOOLTONUM((_tuned # COMMS_VHF # TUNE_FREQ) == COMMS_GUARD_VHF)],
    [MFD_IND_COM_GUARD_UHF, BOOLTONUM((_tuned # COMMS_UHF # TUNE_FREQ) == COMMS_GUARD_UHF)]
];
