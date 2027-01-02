/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_net

Description:
    The members of one of the aircraft's nets, as they are at this moment. Members the crew or the DTC put in a slot
    stay there, and follow the aircraft if its call sign changes. The slots between fill themselves from the member
    directory, with everyone or with one company (NET_FILL_START), so the net keeps up with who is in the mission, unless
    the DTC turned that off.
    A planned member is the aircraft with its subscriber ID, whatever that is called, and without one the aircraft with its
    call sign. One that is not in the mission yet has no aircraft.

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
// This aircraft first, as a flight's shared DTC has each of them in it, this one too
private _all = [[_heli] + ([_heli] call fza_comms_fnc_member)] + _directory;
private _entries = (["Slots", []] call _value) select {
    private _slot = _x param [0, -1, [0]];
    _slot >= 0 && {_slot < NET_SLOTS}
};
// Where each is in them: -1 not in the mission, -2 in another slot already
private _found = _entries apply {-1};
{
    private _same = _x;
    {
        if ((_found # _forEachIndex) != -1) then {continue};
        _x params ["", ["_member", objNull, [objNull]], ["_callSign", "", [""]], ["_id", "", [""]]];
        private _at = _all findIf _same;
        if (_at != -1 && {_at in _found}) then {_at = -2};
        _found set [_forEachIndex, _at];
    } forEach _entries;
} forEach [
    {!isNull _member && {(_x # DIR_HELI) == _member}},
    {_id != "" && {(_x # DIR_ID) == _id}},
    {_callSign != "" && {(_x # DIR_CALLSIGN) == _callSign}}
];
private _used = [];
{
    _x params ["_slot", "", ["_callSign", "", [""]], ["_id", "", [""]]];
    private _at = _found # _forEachIndex;
    if (_at > 0) then {
        (_all # _at) params ["_member", "_callSign", "_id"];
        _used pushBack _member;
        _slots set [_slot, [_member, _callSign, _id]];
    } else {
        if (_at == -1 && {_callSign != ""}) then {_slots set [_slot, [objNull, _callSign, _id]]};
    };
} forEach _entries;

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
    ([_roles, _member, _callSign, _id] call fza_comms_fnc_netRole) params ["_team", "_primary"];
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
