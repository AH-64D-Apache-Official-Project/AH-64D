/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_pageMSGDraw

Description:
    Writes the MSG pages: the messages received, a free text being read, and what can be sent to the net's team.

Parameters:
    _heli - The helicopter
    _mpdIndex - 0 left, 1 right
    _state - The page's state

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 0, _state] call fza_mpd_fnc_pageMSGDraw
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
private _list = [_heli] call fza_comms_fnc_inbox;
private _id = _state get "chosen";
private _at = _list findIf {(_x # INBOX_ID) == _id};
private _message = if (_at == -1) then {[]} else {_list # _at};
// The other crew station, or a newer message, can have taken it off the list
if (_message isEqualTo []) then {
    _state set ["chosen", ""];
    if (_sub == MSG_SUB_RVW) then {
        _sub = MSG_SUB_REC;
        _state set ["sub", _sub];
    };
};

private _cells = createHashMap;
private _selected = 0;
private _pages = 1;
private _page = 0;
private _ready = false;
private _warning = "";
switch (_sub) do {
    case MSG_SUB_REC: {
        // The newest are at the end, where the page stays until the crew turns back from it
        _pages = (ceil (count _list / INBOX_PAGE_CELLS)) max 1;
        _page = _state get "pageNumber";
        if (_page < 0 || {_page >= _pages}) then {_page = _pages - 1};
        private _shown = _list select [_page * INBOX_PAGE_CELLS, INBOX_PAGE_CELLS];
        {
            _x params ["_each", "_type", "_callSign"];
            _cells set [_forEachIndex + 1, [([_type] call fza_comms_fnc_msgInfo) # INFO_MPD, _callSign]];
            if (_each == _id) then {_selected = _forEachIndex + 1};
        } forEach _shown;
        _state set ["shown", _shown apply {_x # INBOX_ID}];
        if (_list isEqualTo []) then {_warning = "NO MESSAGES"};
    };
    case MSG_SUB_RVW: {
        {_cells set [_forEachIndex + 1, ["", _x]]} forEach ((_message # INBOX_DATA) select [0, TEXT_LINES]);
    };
    case MSG_SUB_TEXT: {
        private _lines = [_heli] call fza_comms_fnc_textDraft;
        {_cells set [_forEachIndex + 1, ["", [_x, "?"] select (_x == "")]]} forEach _lines;
        _ready = _lines findIf {_x != ""} != -1;
    };
    case MSG_SUB_MISSION: {
        private _held = MSG_FILES select {([_heli, _x] call fza_comms_fnc_missionFile) isNotEqualTo []};
        private _files = (_state getOrDefault ["files", []]) select {_x in _held};
        {if (_x in _files) then {_cells set [_forEachIndex + 1, ["", "", 1]]}} forEach MSG_FILES;
        _ready = _files isNotEqualTo [];
        if (_ready && {count _files == count _held}) then {_cells set [count MSG_FILES + 1, ["", "", 1]]};
    };
};
if (_sub in [MSG_SUB_TEXT, MSG_SUB_MISSION] && {([_heli] call fza_comms_fnc_team) isEqualTo []}) then {
    ([_heli] call fza_comms_fnc_sendNet) params ["_radio", "_net"];
    _ready = false;
    _warning = format [["NO TEAM ON %1 NET", "NO NET ON %1"] select (_net == COMMS_NET_NONE), COMMS_RADIO_NAMES # _radio];
};
_state set ["page", _page];
_state set ["pages", _pages];

private _chosen = 0;
if (_sub in [MSG_SUB_REC, MSG_SUB_RVW] && {_message isNotEqualTo []}) then {
    _chosen = [2, 1] select (([_message # INBOX_TYPE] call fza_comms_fnc_msgInfo) # INFO_STORE);
};
[_heli, _mpdIndex, _cells, _selected] call fza_comms_fnc_mpdCells;
[_heli, _mpdIndex, 0, _state] call fza_comms_fnc_mpdPreset;
if (_warning != "") then {_heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_COM_NOTICE), _warning]};
_heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_COM_PAGE), format ["%1/%2", _page + 1, _pages]];
{_heli setUserMFDValue [MFD_INDEX_OFFSET(_x # 0), _x # 1]} forEach [
    [MFD_IND_COM_SUBPAGE, _sub],
    [MFD_IND_COM_OPTIONS, 0],
    [MFD_IND_COM_PAGED, BOOLTONUM(_pages > 1)],
    [MFD_IND_MSG_CHOSEN, _chosen],
    [MFD_IND_MSG_SEND, BOOLTONUM _ready]
];
