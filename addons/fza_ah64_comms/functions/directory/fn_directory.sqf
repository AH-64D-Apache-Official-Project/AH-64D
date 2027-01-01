/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_directory

Description:
    The member directory: every crewed aircraft in the mission friendly to this one, its own group first, then by
    subscriber ID. It is made from the aircraft that exist at this moment, so one that is spawned, crewed, left or
    deleted comes and goes by itself on every machine.

Parameters:
    _heli - The helicopter whose crew is looking
    _own  - Include that helicopter itself (default: false)

Returns:
    Array of [helicopter, call sign, subscriber ID, crew names]

Examples:
    --- Code
    [_heli] call fza_comms_fnc_directory
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", ["_own", false]];

(missionNamespace getVariable ["fza_comms_directoryKept", []]) params [["_keptHeli", objNull], ["_keptOwn", false], ["_until", -1], ["_kept", []]];
if (_keptHeli == _heli && {_keptOwn isEqualTo _own} && {diag_tickTime < _until}) exitWith {_kept select {!isNull (_x # DIR_HELI)}};

private _side  = [_heli] call fza_comms_fnc_side;
private _group = group ((crew _heli) param [0, objNull]);
private _ids   = call fza_comms_fnc_subscriberIds;
private _list  = [];
{
    if (!alive _x || {_x == _heli && !_own}) then {continue};
    private _crew = crew _x select {alive _x};
    if (_crew isEqualTo [] || {(_side getFriend ([_x] call fza_comms_fnc_side)) < 0.6}) then {continue};
    ([_x] call fza_comms_fnc_member) params ["_callSign", "_id"];
    if (_callSign == "") then {continue};
    private _order = [1000, 0] select (!isNull _group && {group (_crew # 0) == _group});
    _list pushBack [_order + (_ids find _id), _callSign, [_x, _callSign, _id, _crew apply {name _x}]];
} forEach fza_comms_aircraft;

_list sort true;
_list = _list apply {_x # 2};
fza_comms_directoryKept = [_heli, _own, diag_tickTime + COMMS_DIRECTORY_INTERVAL, _list];
+_list
