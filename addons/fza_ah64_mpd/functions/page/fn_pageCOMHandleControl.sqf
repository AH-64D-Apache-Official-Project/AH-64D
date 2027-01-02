/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_pageCOMHandleControl

Description:
    The buttons of the COM page.

Parameters:
    _heli     - The helicopter
    _mpdIndex - 0 left, 1 right
    _control  - The button pressed
    _state    - The page's state

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 0, "l1", _state] call fza_mpd_fnc_pageCOMHandleControl
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_mpd\headers\mfdConstants.h"
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_mpdIndex", "_control", "_state"];

private _sub = _state get "sub";
private _preset = _state get "preset";
_state set ["nextDraw", 0];
if (_control == "b1") exitWith {[_heli, _mpdIndex, "menu"] call fza_mpd_fnc_setCurrentPage};

// An open list takes the next button
if (_state get "options" == 1) exitWith {
    _state set ["options", 0];
    private _option = ["r2", "r3", "r4", "r5"] find _control;
    if (_option != -1) then {[_heli, [COMMS_FM1_HIGH, COMMS_FM1_NORM, COMMS_FM1_LOW, COMMS_FM1_OFF] # _option] call fza_comms_fnc_powerSet};
};

if (_sub == COM_SUB_PRESETS && {_preset != 0} && {_control in ["t3", "t4", "t5", "t6", "b6"]}) exitWith {
    if (_control == "b6") exitWith {
        [_heli, _mpdIndex, "net", createHashMapFromArray [["preset", _preset]]] call fza_mpd_fnc_setCurrentPage;
    };
    private _radio = ["t3", "t4", "t5", "t6"] find _control;
    [_heli, _radio, [_heli, _radio, _preset] call fza_comms_fnc_presetTuning] call fza_comms_fnc_tune;
};

if (_control == "t1" && {_sub != COM_SUB_DIR}) exitWith {
    [_heli, _mpdIndex, "msg", createHashMapFromArray [["sub", MSG_SUB_SEND]]] call fza_mpd_fnc_setCurrentPage;
};

if (_control == "l6" && {_sub in [COM_SUB_PRESETS, COM_SUB_DIR]}) exitWith {
    if (_sub == COM_SUB_PRESETS && {(_heli getVariable ["fza_comms_presetDir", []]) isEqualTo []}) exitWith {};
    _state set ["sub", [COM_SUB_DIR, COM_SUB_PRESETS] select (_sub == COM_SUB_DIR)];
    _state set ["preset", 0];
    _state set ["item", 1];
    _state set ["store", 0];
    _state set ["search", ""];
    _state set ["pageNumber", 0];
};
if (_sub == COM_SUB_DIR) exitWith {
    private _item = _state get "item";
    private _replacing = _state get "store" == 1;
    switch (_control) do {
        case "t5": {if (_item != 0) then {_state set ["store", [1, 0] select _replacing]}};
        case "b2";
        case "b3": {
            if (_replacing) exitWith {};
            _state set ["pageNumber", (((_state get "pageNumber") + ([-1, 1] select (_control == "b3"))) max 0) min ((_state getOrDefault ["pages", 1]) - 1)];
        };
        case "b5": {
            if (_replacing) exitWith {};
            _state set ["search", ""];
            _state set ["pageNumber", 0];
        };
        case "b6": {
            if (_replacing) exitWith {};
            [_heli, _state, "PRESET SEARCH", "SEARCH", {
                params ["_value", "_state"];
                _state set ["search", _value];
                _state set ["pageNumber", 0];
            }, _state] call fza_comms_fnc_mpdEntry;
        };
        default {
            private _cell = [_control] call fza_comms_fnc_mpdCell;
            if (_cell in [0, 6, 12]) exitWith {};
            private _pressed = [_cell, _cell - 1] select (_cell > 6);
            if (!_replacing) exitWith {
                private _shown = (_state getOrDefault ["shown", []]) param [_pressed - 1, 0];
                if (_shown != 0) then {_state set ["item", [_shown, 0] select (_shown == _item)]};
            };
            private _net = ([_heli, _item] call fza_comms_fnc_presetItem) param [PRESET_NET, COMMS_NET_NONE];
            if (_net != COMMS_NET_NONE && {_pressed > NET_COUNT}) then {[_state, "NO NET AVAILABLE"] call fza_comms_fnc_mpdNotice};
            [_heli, _item, _pressed] call fza_comms_fnc_presetReplace;
            _state set ["store", 0];
            _state set ["sub", COM_SUB_PRESETS];
            _state set ["preset", _pressed];
        };
    };
};

if (_sub == COM_SUB_UTIL) exitWith {
    if (_control == "r5") then {_state set ["options", 1]};
};
if (_control == "t6") exitWith {
    _state set ["sub", COM_SUB_UTIL];
    _state set ["preset", 0];
};

if (_sub == COM_SUB_MAN && {_control in ["b2", "b3", "b5"]}) exitWith {};
switch (_control) do {
    case "b2": {[_heli, COMMS_VHF] call fza_comms_fnc_guard};
    case "b3": {[_heli, COMMS_UHF] call fza_comms_fnc_guard};
    case "b5": {[_heli, _mpdIndex, "msg"] call fza_mpd_fnc_setCurrentPage};
    case "r6": {
        _state set ["sub", [COM_SUB_MAN, COM_SUB_PRESETS] select (_sub == COM_SUB_MAN)];
        _state set ["preset", 0];
    };
    default {
        private _cell = [_control] call fza_comms_fnc_mpdCell;
        if (_cell in [0, 6, 12]) exitWith {};
        if (_sub == COM_SUB_PRESETS) exitWith {
            private _pressed = [_cell, _cell - 1] select (_cell > 6);
            _state set ["preset", [_pressed, 0] select (_pressed == _preset)];
        };
        private _radio = _cell - 7;
        if !(_radio in [COMMS_VHF, COMMS_UHF, COMMS_FM1, COMMS_FM2]) exitWith {};
        [_heli, _state, (COMMS_RADIO_NAMES # _radio) + " FREQ", "FREQ", {
            params ["_frequency", "_radio", "_heli"];
            [_heli, _radio, [_frequency, "", COMMS_PRESET_NONE, COMMS_NET_NONE]] call fza_comms_fnc_tune;
        }, _radio, _radio] call fza_comms_fnc_mpdEntry;
    };
};
