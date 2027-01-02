/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_netSet

Description:
    Changes one of the aircraft's nets, for the whole aircraft. Done by one machine, the one the aircraft is local to, so
    what both crew members change at once is kept.

Parameters:
    _heli - The helicopter
    _net  - 1 to 8
    _what - "member": puts a member in a slot, _args [slot or -1 for the first open one, helicopter or objNull,
                      call sign, subscriber ID, helicopter it replaces (optional)]
            "delete": takes a member out, _args [helicopter or objNull, call sign, subscriber ID]
            "team": in the team or not, _args [helicopter or objNull, call sign, team member]
            "primary": primary or not, _args [helicopter or objNull, call sign, primary member]. The others stay as they
                       are, and an eighth is not taken.
            "name": the suffix shown beside its call sign, in every net, _args [helicopter or objNull, call sign,
                    subscriber ID, suffix, "" for its pilot's name]
            "modem": _args [acknowledge automatically, retries]
            "bind": members now known by another aircraft or call sign (fza_comms_fnc_netBind), _args [slot, helicopter,
                    call sign, helicopter now, call sign now, subscriber ID now] of each
    _args - As above

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 1, "delete", [_member, "GUN12", "1B"]] call fza_comms_fnc_netSet
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_net", "_what", "_args"];

if (isNull _heli || {!(_net in [1, 2, 3, 4, 5, 6, 7, 8])}) exitWith {};
if (!local _heli) exitWith {["fza_comms_netSet", _this, _heli] call CBA_fnc_targetEvent};

private _name  = {format ["fza_comms_net%1_%2", _this, _net]};
private _get   = {+(_heli getVariable [_this call _name, []])};
private _share = {params ["_which", "_value"]; _heli setVariable [_which call _name, _value, true]};
private _isOther = {(_x # 2) != _callSign && {isNull _member || {(_x # 1) != _member}} && {_id == "" || {(_x # 3) != _id}}};

switch (_what) do {
    case "member": {
        _args params [["_slot", -1, [0]], ["_member", objNull, [objNull]], ["_callSign", "", [""]], ["_id", "", [""]], ["_replaced", objNull, [objNull]]];
        private _now = [_heli, _net] call fza_comms_fnc_net;
        if (_slot == -1) then {_slot = _now find []};
        if (_slot < 0 || {_slot >= NET_SLOTS}) exitWith {};
        private _slots = ("Slots" call _get) select {(_x # 0) != _slot && {call _isOther}};
        _slots pushBack [_slot, _member, _callSign, _id];
        ["Slots", _slots] call _share;
        private _out = ("Out" call _get) select {!isNull _x && {_x != _member}};
        if (!isNull _replaced && {_replaced != _member}) then {_out pushBackUnique _replaced};
        ["Out", _out] call _share;
    };
    case "delete": {
        _args params [["_member", objNull, [objNull]], ["_callSign", "", [""]], ["_id", "", [""]]];
        ["Slots", ("Slots" call _get) select _isOther] call _share;
        if (isNull _member) exitWith {};
        private _out = ("Out" call _get) select {!isNull _x};
        _out pushBackUnique _member;
        ["Out", _out] call _share;
    };
    case "team";
    case "primary": {
        _args params [["_member", objNull, [objNull]], ["_callSign", "", [""]], ["_on", true, [true]]];
        private _members = ([_heli, _net] call fza_comms_fnc_net) select {_x isNotEqualTo []};
        private _primary = _what == "primary";
        if (_primary && _on && {({_x # NET_PRI} count _members) >= NET_PRI_MAX}) exitWith {};
        private _roles = "Roles" call _get;
        ["Roles", _members apply {
            private _role = ([_roles] + (_x select [NET_HELI, 3])) call fza_comms_fnc_netRole;
            if (_primary && {(_x # NET_ID) != ""}) then {_role set [1, [PRI_OFF, PRI_ON] select (_x # NET_PRI)]};
            if ((_x # NET_HELI) isEqualTo _member && {(_x # NET_CALLSIGN) == _callSign}) then {
                if (_primary) then {_role set [1, [PRI_OFF, PRI_ON] select _on]} else {_role set [0, _on]};
            };
            (_x select [NET_HELI, 3]) + _role
        }] call _share;
    };
    case "name": {
        _args params [["_member", objNull, [objNull]], ["_callSign", "", [""]], ["_id", "", [""]], ["_suffix", "", [""]]];
        private _names = +(_heli getVariable ["fza_comms_names", []]);
        _names deleteAt ([_names, _member, _callSign, _id] call fza_comms_fnc_memberFind);
        if (_suffix != "") then {_names pushBack [_member, _callSign, _id, _suffix select [0, SUFFIX_LENGTH]]};
        _heli setVariable ["fza_comms_names", _names, true];
    };
    case "bind": {
        private _slots = "Slots" call _get;
        private _roles = "Roles" call _get;
        private _names = +(_heli getVariable ["fza_comms_names", []]);
        private _planned = +(_heli getVariable ["fza_comms_planned", []]);
        {
            _x params ["_slot", "_member", "_callSign", "_memberNow", "_callSignNow", "_idNow"];
            // Unless the crew has changed the slot since
            private _at = _slots findIf {(_x # 0) == _slot && {(_x # 1) isEqualTo _member} && {(_x # 2) == _callSign}};
            if (_at == -1) then {continue};
            private _id = _slots # _at # 3;
            _slots set [_at, [_slot, _memberNow, _callSignNow, _idNow]];
            // The DTC's member keeps its call sign there, with the ID it was found to have
            if (_id != _idNow && {_planned findIf {(_x # 1) == _idNow} == -1}) then {
                private _in = if (_id == "") then {-1} else {_planned findIf {(_x # 1) == _id}};
                if (_in == -1) then {_in = _planned findIf {(_x # 0) == _callSign}};
                if (_in != -1) then {_planned set [_in, [_planned # _in # 0, _idNow]]};
            };
            {
                if ((_x # 0) isEqualTo _member && {(_x # 1) == _callSign}) then {_x set [0, _memberNow]; _x set [1, _callSignNow]; _x set [2, _idNow]};
            } forEach (_roles + _names);
        } forEach _args;
        if (_names isNotEqualTo (_heli getVariable ["fza_comms_names", []])) then {_heli setVariable ["fza_comms_names", _names, true]};
        if (_planned isNotEqualTo (_heli getVariable ["fza_comms_planned", []])) then {_heli setVariable ["fza_comms_planned", _planned, true]};
        ["Slots", _slots] call _share;
        if (_roles isNotEqualTo ("Roles" call _get)) then {["Roles", _roles] call _share};
    };
    case "modem": {["Modem", _args] call _share};
};
