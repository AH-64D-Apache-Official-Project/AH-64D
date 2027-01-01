/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_netBind

Description:
    Ties the members put in the aircraft's nets by subscriber ID or call sign to the aircraft fza_comms_fnc_net finds for
    them, and keeps both right, so they are followed through a change of either and found again in a new aircraft. Done by
    the first player aboard, once a second.

Parameters:
    _heli - The helicopter

Returns:
    Nothing

Examples:
    --- Code
    [_heli] call fza_comms_fnc_netBind
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli"];

private _players = crew _heli select {alive _x && {isPlayer _x}};
if ((_players param [0, objNull]) != player) exitWith {};

for "_net" from 1 to NET_COUNT do {
    private _slots = _heli getVariable ["fza_comms_netSlots_" + str _net, []];
    if (_slots isEqualTo []) then {continue};
    private _now = [_heli, _net] call fza_comms_fnc_net;
    private _changed = [];
    {
        _x params ["_slot", "_member", "_callSign", ["_id", ""]];
        (_now param [_slot, []]) params [["_memberNow", objNull], ["_callSignNow", ""], ["_idNow", ""]];
        if (isNull _memberNow || {[_memberNow, _callSignNow, _idNow] isEqualTo [_member, _callSign, _id]}) then {continue};
        // The slot can be filled by someone else for now, as when it is this aircraft's own
        if (_memberNow isEqualTo _member || {_callSignNow == _callSign} || {_id != "" && {_idNow == _id}}) then {
            _changed pushBack [_slot, _member, _callSign, _memberNow, _callSignNow, _idNow];
        };
    } forEach _slots;
    if (_changed isNotEqualTo []) then {[_heli, _net, "bind", _changed] call fza_comms_fnc_netSet};
};
