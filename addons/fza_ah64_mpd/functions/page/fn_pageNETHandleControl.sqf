/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_pageNETHandleControl

Description:
    The buttons of the NET page and the pages under it.

Parameters:
    _heli     - The helicopter
    _mpdIndex - 0 left, 1 right
    _control  - The button pressed
    _state    - The page's state

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 0, "l1", _state] call fza_mpd_fnc_pageNETHandleControl
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_mpd\headers\mfdConstants.h"
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_mpdIndex", "_control", "_state"];

private _sub = _state get "sub";
private _preset = _state get "preset";
private _net = ([_heli, _preset] call fza_comms_fnc_preset) # PRESET_NET;
private _slot = _state get "slot";
private _member = [([_heli, _net] call fza_comms_fnc_net) param [_slot, []], []] select (_slot == -1);
private _cell = [_control] call fza_comms_fnc_mpdCell;
_state set ["nextDraw", 0];

private _goTo = {
    params ["_to"];
    _state set ["sub", _to];
    _state set ["pageNumber", 0];
    _state set ["options", 0];
    _state set ["store", 0];
    _state set ["search", ""];
    _state set ["member", []];
};

if (_control == "b1") exitWith {[_heli, _mpdIndex, "menu"] call fza_mpd_fnc_setCurrentPage};
if (_control == "b6" && {!(_sub in [NET_SUB_DIR, NET_SUB_SUFFIX])}) exitWith {
    [_heli, _mpdIndex, "com", createHashMapFromArray [["preset", _preset]]] call fza_mpd_fnc_setCurrentPage;
};
if (_control == "t2" && {_sub == NET_SUB_MEMBERS}) exitWith {[NET_SUB_DIR] call _goTo};
if (_control in ["l6", "b4"] && {_sub == NET_SUB_DIR}) exitWith {[NET_SUB_MEMBERS] call _goTo};
private _leaveSuffix = {
    [NET_SUB_MEMBERS] call _goTo;
    _state set ["pageNumber", floor ((_slot max 0) / NET_PAGE_CELLS)];
};
if (_control == "t1" && {_sub == NET_SUB_MEMBERS}) exitWith {
    [NET_SUB_SUFFIX] call _goTo;
    _state set ["suffix", 0];
};
if (_control in ["t1", "b4"] && {_sub == NET_SUB_SUFFIX}) exitWith {call _leaveSuffix};
if (_control == "r6" && {_sub in [NET_SUB_MEMBERS, NET_SUB_EDIT]}) exitWith {
    [[NET_SUB_EDIT, NET_SUB_MEMBERS] select (_sub == NET_SUB_EDIT)] call _goTo;
};
if (_control == "l6" && {_net != COMMS_NET_NONE} && {_sub in [NET_SUB_MEMBERS, NET_SUB_MODEM]}) exitWith {
    [[NET_SUB_MODEM, NET_SUB_MEMBERS] select (_sub == NET_SUB_MODEM)] call _goTo;
};
if (_control in ["b2", "b3"] && {_sub in [NET_SUB_MEMBERS, NET_SUB_DIR, NET_SUB_SUFFIX]}) exitWith {
    _state set ["pageNumber", ((_state get "pageNumber") + ([-1, 1] select (_control == "b3"))) max 0];
};

// The slot of the net beside the button
private _pressedSlot = {
    if (_cell in [0, 6, 12]) exitWith {-1};
    private _index = (_state get "pageNumber") * NET_PAGE_CELLS + ([_cell - 1, _cell - 2] select (_cell > 6));
    [_index, -1] select (_index >= NET_SLOTS)
};

switch (_sub) do {
    case NET_SUB_MEMBERS: {
        private _radio = ["t3", "t4", "t5", "t6"] find _control;
        if (_radio != -1) exitWith {
            [_heli, _radio, [_heli, _radio, _preset] call fza_comms_fnc_presetTuning] call fza_comms_fnc_tune;
        };
        if (_control in ["b4", "b5"]) exitWith {
            if (_member isEqualTo [] || {(_member # NET_ID) == ""}) exitWith {};
            _member params ["_aircraft", "_callSign", "", "_team", "_primary"];
            if (_control == "b4") then {
                [_heli, _net, "team", [_aircraft, _callSign, !_team]] call fza_comms_fnc_netSet;
            } else {
                [_heli, _net, "primary", [_aircraft, _callSign, !_primary]] call fza_comms_fnc_netSet;
            };
        };
        private _pressed = call _pressedSlot;
        if (_pressed == -1 || {_net == COMMS_NET_NONE}) exitWith {};
        private _each = ([_heli, _net] call fza_comms_fnc_net) # _pressed;
        _state set ["slot", [_pressed, -1] select (_pressed == _slot)];
        _state set ["chosen", if (_each isEqualTo []) then {[]} else {[_each # NET_HELI, _each # NET_CALLSIGN]}];
        _state set ["chosenBy", 0];
    };

    case NET_SUB_EDIT: {
        switch (_control) do {
            case "t2": {
                [_heli, _state, "C/S", "CALLSIGN", {
                    params ["_value", "", "_heli"];
                    ["fza_comms_request", [_heli, _value, SOURCE_CREW, clientOwner]] call CBA_fnc_serverEvent;
                }] call fza_comms_fnc_mpdEntry;
            };
            case "t3": {
                [_heli, _state, "LGBW", "ID", {
                    params ["_value", "", "_heli"];
                    ([_heli] call fza_comms_fnc_member) params ["_callSign", "", "_source"];
                    ["fza_comms_request", [_heli, _callSign, _source, clientOwner, _value]] call CBA_fnc_serverEvent;
                }] call fza_comms_fnc_mpdEntry;
            };
            case "l6": {
                if (_preset > NET_COUNT) exitWith {[_state, "NO NET AVAILABLE"] call fza_comms_fnc_mpdNotice};
                [_heli, _preset, PRESET_NET, [COMMS_NET_NONE, 1] select (_net == COMMS_NET_NONE)] call fza_comms_fnc_presetSet;
                _state set ["slot", -1];
            };
            case "r1": {
                if (_slot == -1 || {_net == COMMS_NET_NONE}) exitWith {};
                [_heli, _state, "CALL SIGN", "CALLSIGN", {
                    params ["_value", "_args", "_heli"];
                    _args params ["_state", "_net", "_slot", "_old"];
                    private _directory = [_heli] call fza_comms_fnc_directory;
                    private _found = _directory param [_directory findIf {(_x # DIR_CALLSIGN) == _value}, []];
                    private _aircraft = _found param [DIR_HELI, objNull];
                    [_heli, _net, "member", [_slot, _aircraft, _value, _found param [DIR_ID, ""], _old]] call fza_comms_fnc_netSet;
                    _state set ["chosen", [_aircraft, _value]];
                    _state set ["chosenBy", diag_tickTime + NET_EDIT_WAIT];
                }, [_state, _net, _slot, _member param [NET_HELI, objNull]]] call fza_comms_fnc_mpdEntry;
            };
            case "r2": {
                if (_member isEqualTo []) exitWith {};
                [_heli, _state, "SUBSCRIBER", "ID", {
                    params ["_value", "_args", "_heli"];
                    _args params ["_state", "_net", "_slot", "_old", "_callSign"];
                    private _directory = [_heli] call fza_comms_fnc_directory;
                    private _found = _directory param [_directory findIf {(_x # DIR_ID) == _value}, []];
                    private _aircraft = _found param [DIR_HELI, objNull];
                    _callSign = _found param [DIR_CALLSIGN, _callSign];
                    [_heli, _net, "member", [_slot, _aircraft, _callSign, _value, _old]] call fza_comms_fnc_netSet;
                    _state set ["chosen", [_aircraft, _callSign]];
                    _state set ["chosenBy", diag_tickTime + NET_EDIT_WAIT];
                }, [_state, _net, _slot, _member # NET_HELI, _member # NET_CALLSIGN]] call fza_comms_fnc_mpdEntry;
            };
            case "r3": {
                if (_member isEqualTo []) exitWith {};
                [_heli, _net, "delete", _member select [NET_HELI, 3]] call fza_comms_fnc_netSet;
                _state set ["slot", -1];
            };
            default {
                private _field = ["l1", "l2", "l3", "l4", "l5", "r5"] find _control;
                if (_field == -1) exitWith {};
                ([
                    ["UNIT ID", "UNIT", 0],
                    ["CALL SIGN", "CALLSIGN", 0],
                    ["VHF FREQ", "FREQ", COMMS_VHF],
                    ["UHF FREQ", "FREQ", COMMS_UHF],
                    ["FM1 FREQ", "FREQ", COMMS_FM1],
                    ["FM2 FREQ", "FREQ", COMMS_FM2]
                ] # _field) params ["_prompt", "_kind", "_radio"];
                [_heli, _state, _prompt, _kind, {
                    params ["_value", "_args", "_heli"];
                    _args params ["_preset", "_field"];
                    [_heli, _preset, _field, _value] call fza_comms_fnc_presetSet;
                }, [_preset, _field], _radio] call fza_comms_fnc_mpdEntry;
            };
        };
    };

    case NET_SUB_MODEM: {
        ([_heli, _net] call fza_comms_fnc_netModem) params ["_ack", "_retries"];
        if (_state get "options" == 1) exitWith {
            _state set ["options", 0];
            private _option = ["l3", "l4", "l5"] find _control;
            if (_option != -1) then {[_heli, _net, "modem", [_ack, 2 - _option]] call fza_comms_fnc_netSet};
        };
        switch (_control) do {
            case "l2": {[_heli, _net, "modem", [!_ack, _retries]] call fza_comms_fnc_netSet};
            case "l3": {_state set ["options", 1]};
        };
    };

    case NET_SUB_SUFFIX: {
        private _suffix = _state get "suffix";
        if (_control == "t4") exitWith {
            if (_suffix == 0 || {_member isEqualTo []}) exitWith {};
            // An open one gives the pilot's name back
            [_heli, _net, "name", (_member select [NET_HELI, 3]) + [[_heli, _suffix] call fza_comms_fnc_suffix]] call fza_comms_fnc_netSet;
            call _leaveSuffix;
        };
        private _pressed = (_state get "pageNumber") * SUFFIX_PAGE_CELLS + _cell;
        if (_cell == 0 || {_pressed > SUFFIX_COUNT}) exitWith {};
        _state set ["suffix", [_pressed, 0] select (_pressed == _suffix)];
    };

    case NET_SUB_DIR: {
        private _wanted = _state getOrDefault ["member", []];
        private _directory = [_heli] call fza_comms_fnc_memberDir;
        private _found = _directory param [_directory findIf {(_x select [0, 2]) isEqualTo _wanted}, []];
        private _store = {
            params ["_slot", ["_old", objNull]];
            _found params ["_aircraft", "_callSign", "_id"];
            [_heli, _net, "member", [_slot, _aircraft, _callSign, _id, _old]] call fza_comms_fnc_netSet;
        };

        // STORE REPLACE takes the next member button
        if (_state get "store" == 1) exitWith {
            if (_control == "t5") exitWith {_state set ["store", 0]; _state set ["pageNumber", 0]};
            private _pressed = call _pressedSlot;
            if (_pressed == -1) exitWith {};
            if (_found isNotEqualTo []) then {
                private _each = ([_heli, _net] call fza_comms_fnc_net) # _pressed;
                [_pressed, _each param [NET_HELI, objNull]] call _store;
            };
            // Back to the net with the new member selected
            [NET_SUB_MEMBERS] call _goTo;
            _state set ["pageNumber", floor (_pressed / NET_PAGE_CELLS)];
            if (_found isNotEqualTo []) then {
                _state set ["slot", _pressed];
                _state set ["chosen", _found select [0, 2]];
                _state set ["chosenBy", diag_tickTime + NET_EDIT_WAIT];
            };
        };

        switch (_control) do {
            case "b5": {
                _state set ["search", ""];
                _state set ["pageNumber", 0];
            };
            case "b6": {
                [_heli, _state, "MBR SEARCH", "SEARCH", {
                    params ["_value", "_state"];
                    _state set ["search", _value];
                    _state set ["pageNumber", 0];
                }, _state] call fza_comms_fnc_mpdEntry;
            };
            case "t5";
            case "t6": {
                if (_found isEqualTo []) exitWith {};
                if (_net == COMMS_NET_NONE) exitWith {[_state, "PRESET HAS NO NET"] call fza_comms_fnc_mpdNotice};
                private _members = [_heli, _net] call fza_comms_fnc_net;
                if (_members findIf {(_x param [NET_CALLSIGN, ""]) isEqualTo (_found # DIR_CALLSIGN)} != -1) exitWith {[_state, "ALREADY IN NET"] call fza_comms_fnc_mpdNotice};
                if (_control == "t5") exitWith {
                    _state set ["store", 1];
                    _state set ["pageNumber", 0];
                };
                private _open = _members findIf {_x isEqualTo []};
                if (_open == -1) exitWith {[_state, "NET FULL"] call fza_comms_fnc_mpdNotice};
                [-1] call _store;
                [_state, format ["%1 STORED TO %2", _found # DIR_CALLSIGN, _open + 1]] call fza_comms_fnc_mpdNotice;
            };
            default {
                private _index = [_cell - 1, _cell - 3] select (_cell > 6);
                if (_cell in [0, 5, 6, 11, 12]) exitWith {};
                private _pressed = (_state getOrDefault ["shown", []]) param [_index, []];
                _state set ["member", [_pressed, []] select (_pressed isEqualTo _wanted)];
            };
        };
    };
};
