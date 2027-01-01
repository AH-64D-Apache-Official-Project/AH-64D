/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_net

Description:
    The members of one of the aircraft's nets, as they are at this moment. Members the crew or the DTC put in a slot
    stay there, and follow the aircraft if its call sign changes. The slots between fill themselves from the member
    directory, with everyone or with one company (NET_FILL_START), so the net keeps up with who is in the mission, unless
    the DTC turned that off.
    A planned member that is not in the mission yet has no aircraft, and gets one when an aircraft takes the call sign.

Parameters:
    _heli - The helicopter
    _net  - 1 to 8

Returns:
    Array - 15 slots, each [] or [helicopter, call sign, subscriber ID, team member, primary member]

Examples:
    --- Code
    [_heli, 1] call fza_comms_fnc_net
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_net"];

private _slots = [];
for "_i" from 1 to NET_SLOTS do {_slots pushBack []};
if !(_net in [1, 2, 3, 4, 5, 6, 7, 8]) exitWith {_slots};

private _value = {
    params ["_name", "_default"];
    private _v = _heli getVariable [format ["fza_comms_net%1_%2", _name, _net], _default];
    [_default, _v] select (_v isEqualType _default)
};
private _directory = [_heli] call fza_comms_fnc_directory;
private _own = ([_heli] call fza_comms_fnc_member) # MEMBER_CALLSIGN;
private _used = [];
{
    _x params [["_slot", -1, [0]], ["_member", objNull, [objNull]], ["_callSign", "", [""]], ["_id", "", [""]]];
    if (_slot < 0 || {_slot >= NET_SLOTS}) then {continue};
    // A flight's shared DTC has each of them in it, this one too
    if (_member == _heli || {isNull _member && {_callSign == _own}}) then {continue};
    private _at = _directory findIf {(_x # DIR_HELI) == _member || {isNull _member && {_callSign != ""} && {(_x # DIR_CALLSIGN) == _callSign}}};
    if (_at == -1 && {!isNull _member}) then {_at = _directory findIf {(_x # DIR_CALLSIGN) == _callSign}};
    if (_at != -1) then {
        (_directory # _at) params ["_member", "_callSign", "_id"];
        if (_member in _used) then {continue};
        _used pushBack _member;
        _slots set [_slot, [_member, _callSign, _id]];
    } else {
        if (_callSign != "") then {_slots set [_slot, [objNull, _callSign, _id]]};
    };
} forEach (["Slots", []] call _value);

private _fill = ["Auto", NET_FILL_START(_net)] call _value;
if (_fill != NET_FILL_NONE) then {
    private _out = ["Out", []] call _value;
    {
        _x params ["_member", "_callSign", "_id"];
        if (_member in _used || {_member in _out} || {_fill > NET_FILL_ALL && {([_id] call fza_comms_fnc_company) != _fill - 1}}) then {continue};
        private _slot = _slots find [];
        if (_slot == -1) exitWith {};
        _slots set [_slot, [_member, _callSign, _id]];
    } forEach _directory;
};

// All are in the team but those the crew took out of it
private _roles = ["Roles", []] call _value;
{
    if (_x isEqualTo []) then {continue};
    _x params ["_member", "_callSign", "_id"];
    ([_roles, _member, _callSign] call fza_comms_fnc_netRole) params ["_team", "_primary"];
    _x append [_id != "" && _team, [_primary, PRI_OFF] select (_id == "")];
} forEach _slots;

// The crew's primary members first, then the others in order while there is room
private _room = NET_PRI_MAX;
{
    private _setting = _x;
    {
        if ((_x param [NET_PRI, true]) isNotEqualTo _setting) then {continue};
        private _primary = _setting != PRI_OFF && {_room > 0};
        if (_primary) then {_room = _room - 1};
        _x set [NET_PRI, _primary];
    } forEach _slots;
} forEach [PRI_ON, PRI_AUTO, PRI_OFF];
_slots
