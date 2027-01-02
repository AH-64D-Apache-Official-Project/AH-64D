/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_msgApply

Description:
    Puts what came in a message into the aircraft's files.

Parameters:
    _heli - The helicopter
    _type - The type, from comms.h
    _callSign - Who sent it
    _data - What it held

Returns:
    Boolean - false for a message that is only read, or one that isn't as expected

Examples:
    --- Code
    [_heli, "PP", "GUN12", [[1000, 2000, 50]]] call fza_comms_fnc_msgApply
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
#include "\fza_ah64_dms\headers\constants.h"
params ["_heli", "_type", "_callSign", "_data"];
if !(_data isEqualType []) exitWith {false};

// A whole file, in place of the aircraft's own
private _file = {
    params ["_name", "_count", "_least"];
    if (count _data != _count) exitWith {false};
    private _bad = _data findIf {
        _x isNotEqualTo -1 && {!(_x isEqualTypeParams ["", []]) || {count (_x # 1) < _least} || {(_x # 1) findIf {!(_x isEqualTypeParams [0, 0])} != -1}}
    };
    if (_bad != -1) exitWith {false};
    _heli setVariable [_name, +_data, true];
    true
};

switch (_type) do {
    case MSG_PP: {
        private _pos = _data param [0, []];
        if !(_pos isEqualTypeParams [0, 0, 0]) exitWith {false};
        // That aircraft's last place, a free one, or the one stored longest ago
        private _ids = [];
        for "_i" from 0 to PP_COUNT - 1 do {_ids pushBack [POINT_TYPE_CM, PP_FIRST + _i]};
        private _short = [_callSign] call fza_comms_fnc_callSignShort;
        private _texts = _ids apply {
            private _text = [_heli, _x, POINT_GET_FREE_TEXT] call fza_dms_fnc_pointGetValue;
            if (isNil "_text") then {false} else {_text}
        };
        private _names = _heli getVariable ["fza_comms_ppNames", _ids apply {""}];
        private _at = _names find _callSign;
        if (_at != -1 && {(_texts # _at) isNotEqualTo _short}) then {_at = -1};
        if (_at == -1) then {_at = _texts find false};
        private _next = _heli getVariable ["fza_comms_ppNext", 0];
        if (_at == -1) then {
            _at = _next;
            [_heli, "fza_comms_ppNext", (_next + 1) % PP_COUNT] call fza_fnc_updateNetworkGlobal;
        };
        _names = _names apply {[_x, ""] select (_x == _callSign)};
        _names set [_at, _callSign];
        [_heli, "fza_comms_ppNames", _names] call fza_fnc_updateNetworkGlobal;
        [_heli, _ids # _at, "ID", _short, [_pos # 0, _pos # 1, 0], _pos # 2] call fza_dms_fnc_pointCreate;
        true
    };
    case MSG_BDA: {
        [_heli, _data select {_x isEqualTypeParams ["", "", "", []]}] call fza_dms_fnc_addShotIdm;
        true
    };
    case MSG_FARM: {
        if !(_data isEqualTypeParams ["", "", [], 0, 0, 0, 0, 0, 0, 0, 0, 0]) exitWith {false};
        // Newest first, one for each call sign
        private _reports = (_heli getVariable ["fza_comms_farm", []]) select {(_x # FARM_CALLSIGN) != _callSign};
        [_heli, "fza_comms_farm", ([_data] + _reports) select [0, FARM_REPORTS]] call fza_fnc_updateNetworkGlobal;
        true
    };
    case MSG_TGT: {
        private _targets = (_data select {_x isEqualTypeParams [[], 0, false]}) apply {(_x select [0, 3]) + [CBA_missionTime]};
        [_heli, "fza_comms_targets", _targets] call fza_fnc_updateNetworkGlobal;
        true
    };
    case MSG_RFHO: {
        if !(_data isEqualTypeParams [objNull, [], 0, false, 0]) exitWith {false};
        _data params ["_target", "_pos", "_kind", "_moving", "_scanned"];
        if (!alive _target || {!(_pos isEqualTypeParams [0, 0, 0])}) exitWith {false};
        // The NTS until this aircraft's own radar scans, and on the TSD with the targets others have sent
        [_heli, "fza_ah64_fcrNts", [_target, _pos, [_pos, _kind, _moving, _target, 0, 0, _heli distance _pos], _scanned]] call fza_fnc_updateNetworkGlobal;
        private _others = ([_heli] call fza_comms_fnc_targets) select {(_x # 0) distance2D _pos > 1};
        [_heli, "fza_comms_targets", _others + [[_pos, _kind, _moving, CBA_missionTime]]] call fza_fnc_updateNetworkGlobal;
        true
    };
    case MSG_AREAS: {["fza_dms_areas", AREA_COUNT, 3] call _file};
    case MSG_LINES: {["fza_dms_lines", LINE_COUNT, 2] call _file};
    case MSG_LASER: {
        private _codes = +(_heli getVariable ["fza_ah64_laserChannelIndex", createHashMap]);
        {
            _x params ["_channel", "_code"];
            if (_channel in _codes && {_code > 0}) then {_codes set [_channel, _code]};
        } forEach (_data select {_x isEqualTypeParams ["", 0]});
        _heli setVariable ["fza_ah64_laserChannelIndex", _codes, true];
        true
    };
    default {false};
}
