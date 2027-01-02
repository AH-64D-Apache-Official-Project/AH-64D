/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_pageMSGHandleControl

Description:
    Handles the MSG pages: storing, reading and deleting messages, and sending free text and mission files.

Parameters:
    _heli - The helicopter
    _mpdIndex - 0 left, 1 right
    _control - The button pressed
    _state - The page's state

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 0, "t2", _state] call fza_mpd_fnc_pageMSGHandleControl
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_mpd\headers\mfdConstants.h"
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_mpdIndex", "_control", "_state"];

private _sub = _state get "sub";
private _id = _state get "chosen";
private _receiving = _sub in [MSG_SUB_REC, MSG_SUB_RVW];
_state set ["nextDraw", 0];

private _goTo = {
    params ["_to"];
    _state set ["sub", _to];
    _state set ["chosen", ""];
    _state set ["pageNumber", -1];
};

if (_control == "b1") exitWith {[_heli, _mpdIndex, "menu"] call fza_mpd_fnc_setCurrentPage};
if (_control == "b5" && {_sub != MSG_SUB_MISSION}) exitWith {
    if (_sub == MSG_SUB_REC) exitWith {[_heli, _mpdIndex, "com"] call fza_mpd_fnc_setCurrentPage};
    [MSG_SUB_REC] call _goTo;
};
if (_control == "b6" && {_sub != MSG_SUB_MISSION}) exitWith {[[MSG_SUB_TEXT, MSG_SUB_SEND] select (_sub == MSG_SUB_TEXT)] call _goTo};
if (_control == "t1" && _receiving) exitWith {[MSG_SUB_SEND] call _goTo};
if (_control == "t6" && !_receiving) exitWith {
    [_heli, _mpdIndex, "com", createHashMapFromArray [["sub", COM_SUB_UTIL]]] call fza_mpd_fnc_setCurrentPage;
};

if (_receiving) exitWith {
    private _list = [_heli] call fza_comms_fnc_inbox;
    private _at = _list findIf {(_x # INBOX_ID) == _id};
    if (_at != -1 && {_control == "t2" || {_control == "t3" && {_sub == MSG_SUB_REC}}}) exitWith {
        private _info = [_list # _at # INBOX_TYPE] call fza_comms_fnc_msgInfo;
        if (_control == "t3") exitWith {
            [_heli, _id] call fza_comms_fnc_msgDelete;
            [MSG_SUB_REC] call _goTo;
        };
        if (_info # INFO_STORE) exitWith {
            private _notice = ["NOT STORED", (_info # INFO_MPD) + " STORED"] select ([_heli, _id] call fza_comms_fnc_msgStore);
            [_state, _notice] call fza_comms_fnc_mpdNotice;
            _state set ["chosen", ""];
        };
        _state set ["sub", [MSG_SUB_RVW, MSG_SUB_REC] select (_sub == MSG_SUB_RVW)];
    };
    if (_sub != MSG_SUB_REC) exitWith {};
    if (_control in ["b2", "b3"]) exitWith {
        private _page = (_state getOrDefault ["page", 0]) + ([-1, 1] select (_control == "b3"));
        _state set ["pageNumber", [_page max 0, -1] select (_page >= (_state getOrDefault ["pages", 1]) - 1)];
    };
    private _cell = [_control] call fza_comms_fnc_mpdCell;
    if (_cell == 0) exitWith {};
    private _pressed = (_state getOrDefault ["shown", []]) param [_cell - 1, ""];
    _state set ["chosen", [_pressed, ""] select (_pressed == _id)];
};

if (_control == "r1" && {_sub in [MSG_SUB_SEND, MSG_SUB_MISSION]}) exitWith {
    [[MSG_SUB_MISSION, MSG_SUB_SEND] select (_sub == MSG_SUB_MISSION)] call _goTo;
};

if (_sub == MSG_SUB_MISSION) exitWith {
    private _held = MSG_FILES select {([_heli, _x] call fza_comms_fnc_missionFile) isNotEqualTo []};
    private _files = (_state getOrDefault ["files", []]) select {_x in _held};
    if (_control == "b4") exitWith {_state set ["files", [_held, []] select (count _files == count _held)]};
    if (_control == "r6") exitWith {
        private _team = [_heli] call fza_comms_fnc_team;
        if (_team isEqualTo [] || {_files isEqualTo []}) exitWith {};
        private _radio = ([_heli] call fza_comms_fnc_sendNet) # 0;
        {[_heli, _x, [_heli, _x] call fza_comms_fnc_missionFile, _team, _radio] call fza_comms_fnc_msgSend} forEach _files;
        _state set ["files", []];
        [_state, "MISSION SENT"] call fza_comms_fnc_mpdNotice;
    };
    private _type = MSG_FILES param [["l2", "l3", "r2"] find _control, ""];
    if (_type == "") exitWith {};
    if !(_type in _held) exitWith {[_state, "NO " + _type + " STORED"] call fza_comms_fnc_mpdNotice};
    _state set ["files", if (_type in _files) then {_files - [_type]} else {_files + [_type]}];
};

if (_sub == MSG_SUB_TEXT) exitWith {
    private _lines = [_heli] call fza_comms_fnc_textDraft;
    private _line = ["l1", "l2", "l3", "l4"] find _control;
    if (_line != -1) exitWith {
        [_heli, _state, format ["TEXT %1", _line + 1], "TEXT", {
            params ["_value", "_line", "_heli"];
            private _lines = [_heli] call fza_comms_fnc_textDraft;
            _lines set [_line, _value];
            _heli setVariable ["fza_comms_textDraft", _lines];
        }, _line, 0, _lines # _line] call fza_comms_fnc_mpdEntry;
    };
    if (_control == "b4") exitWith {_heli setVariable ["fza_comms_textDraft", []]};
    if (_control != "r6" || {_lines findIf {_x != ""} == -1}) exitWith {};
    private _team = [_heli] call fza_comms_fnc_team;
    if (_team isEqualTo []) exitWith {};
    [_heli, MSG_TEXT, _lines, _team, ([_heli] call fza_comms_fnc_sendNet) # 0] call fza_comms_fnc_msgSend;
    [_state, "FREE TEXT SENT"] call fza_comms_fnc_mpdNotice;
};
