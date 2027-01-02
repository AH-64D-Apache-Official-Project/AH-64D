/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_memberUpdate

Description:
    Server only, every second: keeps the directory right as aircraft are placed, spawned by a Zeus or a script,
    crewed, left and lost.

    An aircraft gets a call sign when it is first crewed, from the editor if set there, otherwise from its group's
    name. A player's call sign follows them to the next aircraft they fly. Where the DTC in it has call signs to be used,
    it gets the one for its subscriber ID.

Parameters:
    None

Returns:
    Nothing

Examples:
    --- Code
    call fza_comms_fnc_memberUpdate
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
if (!isServer) exitWith {};

fza_comms_aircraft = fza_comms_aircraft select {!isNull _x};
{
    if (!alive _x) then {continue};
    private _heli = _x;
    private _crew = crew _heli select {alive _x};
    if (_crew isEqualTo []) then {continue};

    // The gunner's only until there has been a pilot, so the call sign stays when the pilot gets out
    private _last = _heli getVariable ["fza_comms_pilot", ""];
    private _flying = ([driver _heli] + ([[], [gunner _heli]] select (_last == ""))) select {alive _x && {isPlayer _x}};
    private _uid = if (_flying isEqualTo []) then {""} else {getPlayerUID (_flying # 0)};
    ([_heli] call fza_comms_fnc_member) params ["_callSign", "", "_source"];

    if (_uid != "" && {_uid != _last}) then {
        _heli setVariable ["fza_comms_pilot", _uid];
        (fza_comms_pilots getOrDefault [_uid, ["", SOURCE_AUTO]]) params ["_theirs", "_theirSource"];
        if (_theirs != "" && {_theirs != _callSign} && {_source == SOURCE_AUTO}) then {
            [_heli, _theirs, _theirSource] call fza_comms_fnc_memberSet;
            _callSign = _theirs;
        };
    };
    private _first = _callSign == "";
    if (_first) then {
        // Left until the next time, as whoever spawned it may still be naming the group
        if !(_heli getVariable ["fza_comms_crewed", false]) exitWith {_heli setVariable ["fza_comms_crewed", true]};
        private _set = _heli getVariable ["fza_comms_callSignSet", ""];
        if (_set isEqualType "" && {_set != ""}) then {
            [_heli, _set, SOURCE_DTC] call fza_comms_fnc_memberSet;
        } else {
            [_heli, groupId group (_crew # 0), SOURCE_AUTO] call fza_comms_fnc_memberSet;
        };
    };
    if (_first) then {
        private _planned = [_heli] call fza_comms_fnc_memberPlanned;
        if (_planned != "") then {[_heli, _planned, SOURCE_DTC] call fza_comms_fnc_memberSet};
    };
} forEach +fza_comms_aircraft;
