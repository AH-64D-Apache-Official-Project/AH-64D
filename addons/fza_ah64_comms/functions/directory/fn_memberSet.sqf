/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_memberSet

Description:
    Server only: gives an aircraft a call sign and the subscriber ID that goes with it (fza_comms_fnc_subscriberId), and
    shares them. An ID that a DTC or the crew asked for stays when the call sign changes.

    No two aircraft have the same one. What a DTC or the crew asks for moves an automatic one out of the way, which is
    numbered on. Otherwise it is the newcomer that is numbered on, and whoever asked is told.

Parameters:
    _heli   - The helicopter
    _name   - The call sign wanted, or the group's name to make one from
    _source - "AUTO", "DTC" or "CREW"
    _asker  - Owner ID of the machine that asked, -1 when nobody did (default: -1)
    _id     - The subscriber ID wanted, "" to keep or be given one (default: "")

Returns:
    Nothing

Examples:
    --- Code
    [_heli, "GUN12", "DTC", 3] call fza_comms_fnc_memberSet
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params [["_heli", objNull, [objNull]], ["_name", "", [""]], ["_source", SOURCE_AUTO, [""]], ["_asker", -1, [0]], ["_id", "", [""]]];
if (!isServer || {isNull _heli} || {!alive _heli}) exitWith {};

private _others = fza_comms_aircraft select {alive _x && {_x != _heli}};
private _member = [_heli] call fza_comms_fnc_member;
private _old = _member # MEMBER_CALLSIGN;

private _exact = _source != SOURCE_AUTO || {_name == _old} || {count _name <= CALLSIGN_LENGTH && {!(" " in _name)}};
private _wanted = [_name, [], _exact] call fza_comms_fnc_callSign;
private _holder = _others param [_others findIf {([_x] call fza_comms_fnc_member) # MEMBER_CALLSIGN == _wanted}, objNull];
private _givesWay = !isNull _holder && {
    private _uid = _heli getVariable ["fza_comms_pilot", ""];
    (_source != SOURCE_AUTO && {([_holder] call fza_comms_fnc_member) # MEMBER_SOURCE == SOURCE_AUTO})
    || {_uid != "" && {(_holder getVariable ["fza_comms_pilot", ""]) == _uid} && {crew _holder findIf {alive _x} == -1}}
};

private _taken = _others apply {([_x] call fza_comms_fnc_member) # MEMBER_CALLSIGN};
private _callSign = if (_givesWay || {isNull _holder}) then {_wanted} else {[_name, _taken, _exact] call fza_comms_fnc_callSign};
// Every number of that name is taken
if (_callSign == "") then {_callSign = ["AH", _taken] call fza_comms_fnc_callSign};

private _chosen = {_this getVariable ["fza_comms_idChosen", false]};
private _newId = toUpperANSI _id;
if !(_newId in (call fza_comms_fnc_subscriberIds)) then {_newId = ""};
private _idHolder = if (_newId == "") then {objNull} else {_others param [_others findIf {([_x] call fza_comms_fnc_member) # MEMBER_ID == _newId}, objNull]};
if (!isNull _idHolder && {_idHolder call _chosen}) then {_newId = ""; _idHolder = objNull};
if (_newId != "") then {
    _heli setVariable ["fza_comms_idChosen", true];
} else {
    // The one giving way to this call sign gets another ID with its new one
    private _staying = _others select {!_givesWay || {_x != _holder} || {_x call _chosen}};
    private _idsTaken = _staying apply {([_x] call fza_comms_fnc_member) # MEMBER_ID};
    _newId = _member # MEMBER_ID;
    if (_newId == "" || {_newId in _idsTaken} || {_callSign != _old && {!(_heli call _chosen)}}) then {
        _newId = [_callSign, _idsTaken, _newId] call fza_comms_fnc_subscriberId;
    };
};

private _new = [_callSign, _newId, _source];
if (_new isNotEqualTo _member) then {_heli setVariable ["fza_comms_member", _new, true]};

private _pilot = _heli getVariable ["fza_comms_pilot", ""];
if (_pilot != "") then {fza_comms_pilots set [_pilot, [_callSign, _source]]};

if (_givesWay) then {[_holder, _wanted, SOURCE_AUTO] call fza_comms_fnc_memberSet};
if (!isNull _idHolder && {_idHolder != _holder || {!_givesWay}}) then {
    ([_idHolder] call fza_comms_fnc_member) params ["_itsCallSign", "", "_itsSource"];
    [_idHolder, _itsCallSign, _itsSource] call fza_comms_fnc_memberSet;
};
if (_asker != -1 && {_callSign != _wanted || {_id != "" && {_newId != toUpperANSI _id}}}) then {
    private _notice = [_heli, "TAKEN", _callSign, _newId];
    if (_asker == clientOwner) then {
        ["fza_comms_notice", _notice] call CBA_fnc_localEvent;
    } else {
        ["fza_comms_notice", _notice, _asker] call CBA_fnc_ownerEvent;
    };
};
