/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_msgReceive

Description:
    A message has come in for an aircraft on this machine: answered if it is a query, stored if it answers one of ours,
    and otherwise kept for the crew. It is acknowledged unless the net is set not to.

Parameters:
    _to - The helicopter it is for
    _message - The message, see comms.h

Returns:
    Nothing

Examples:
    --- Code
    [_heli, _message] call fza_comms_fnc_msgReceive
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_to", "_message"];

// The sender tries again, and finds the machine that has it by then
if (isNull _to || {!local _to}) exitWith {};
_message params ["_id", "_type", "_from", "_callSign", "_freq", "_radio", "_data", "_owner", "_reply"];
private _net = [_to, _from, _freq, _radio] call fza_comms_fnc_msgHeard;
if (_net == COMMS_NET_NONE) exitWith {};

private _heard = _to getVariable ["fza_comms_heard", []];
private _new = !(_id in _heard);
if (_new) then {
    _heard pushBack _id;
    if (count _heard > MSG_KEEP_HEARD) then {_heard deleteAt 0};
    _to setVariable ["fza_comms_heard", _heard];
};
if (([_to, _net] call fza_comms_fnc_netModem) # 0) then {
    if (_owner == clientOwner) then {
        [_id, _to] call fza_comms_fnc_msgAck;
    } else {
        ["fza_comms_ack", [_id, _to], _owner] call CBA_fnc_ownerEvent;
    };
};
if (!_new) exitWith {};

([_type] call fza_comms_fnc_msgInfo) params ["_name", "_short", "_tone"];
if (_type in [MSG_PP_QUERY, MSG_BDA_QUERY, MSG_FARM_QUERY]) exitWith {
    [_to, _name, _short, false] call fza_comms_fnc_advisory;
    [_to, _from, _callSign, _type, _freq, _radio] call fza_comms_fnc_msgAnswer;
};
if (_reply) then {
    [_to, _type, _callSign, _data] call fza_comms_fnc_msgApply;
} else {
    private _inbox = +(_to getVariable ["fza_comms_inbox", []]);
    _to setVariable ["fza_comms_msg_" + _id, [_type, _callSign, [dayTime, "HH:MM:SS"] call BIS_fnc_timeToString, _data], true];
    _inbox pushBack _id;
    while {count _inbox > INBOX_MAX} do {_to setVariable ["fza_comms_msg_" + (_inbox deleteAt 0), nil, true]};
    _to setVariable ["fza_comms_inbox", _inbox, true];
};
[_to, _name, _short, _tone && !_reply] call fza_comms_fnc_advisory;
