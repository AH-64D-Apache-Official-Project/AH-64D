/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_tsdRptHandleControl

Description:
    Handles the TSD's RPT page: which report, all of it or a part, sent or asked for, and to whom. Without a report, whether
    the aircraft answers others' queries by itself (fza_comms_fnc_msgAnswer).

Parameters:
    _heli - The helicopter
    _mpdIndex - 0 left, 1 right
    _control - The button pressed
    _state - The TSD page's state

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 0, "l1", _state] call fza_mpd_fnc_tsdRptHandleControl
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_mpd\headers\tsd.hpp"
#include "\fza_ah64_mpd\headers\mfdConstants.h"
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_mpdIndex", "_control", "_state"];

private _report = _state getOrDefault ["rpt", 0];
private _query = _state getOrDefault ["rptQuery", 0] == 1;
private _option = _state getOrDefault ["rptOption", 0];
_state set ["nextDraw", 0];

private _pressed = if (_report == 0) then {0} else {[_heli, _control, _state] call fza_comms_fnc_subscriberControl};
if (_pressed == 1) exitWith {};
if (_pressed == 2) exitWith {
    private _type = [MSG_BDA, MSG_TGT, MSG_PP, MSG_FARM] # (_report - 1);
    private _data = [];
    if (_query) then {
        _type = [MSG_BDA_QUERY, "", MSG_PP_QUERY, MSG_FARM_QUERY] # (_report - 1);
    } else {
        _data = switch (_report) do {
            case RPT_BDA: {[_heli, _option == RPT_ONE] call fza_comms_fnc_shots};
            case RPT_TGT: {[_heli, _state] call fza_mpd_fnc_tsdRptTargets};
            case RPT_PP: {[getPosASL _heli]};
            case RPT_FARM: {[_heli] call fza_comms_fnc_farm};
        };
    };
    if (_type == "" || {!_query && {_data isEqualTo []}}) exitWith {};
    private _members = ([_heli, _state] call fza_comms_fnc_subscribers) select {_x # 2};
    [_heli, _type, _data, _members apply {_x select [0, 2]}, ([_heli] call fza_comms_fnc_sendNet) # 0] call fza_comms_fnc_msgSend;
};

// ALL, and OWN or PRI, in FARM's place
if (!_query && {_report in [RPT_BDA, RPT_TGT]} && {_control in ["l4", "l5"]}) exitWith {
    private _wanted = [RPT_ONE, RPT_ALL] select (_control == "l4");
    if (_report == RPT_BDA) exitWith {_state set ["rptOption", _wanted]};
    // Neither leaves the targets to the cursor (fza_mpd_fnc_cursorEnter)
    _state set ["rptOption", [_wanted, 0] select (_wanted == _option)];
    _state set ["rptPicks", []];
};

private _chosen = (["l1", "l2", "l3", "l4"] find _control) + 1;
if (_chosen != 0) exitWith {
    if (_chosen == _report) then {_chosen = 0};
    _state set ["rpt", _chosen];
    _state set ["showScale", 0];
    _state set ["rptQuery", 0];
    _state set ["rptOption", [0, RPT_ONE] select (_chosen == RPT_BDA)];
    _state set ["rptPicks", []];
    _state set ["subs", []];
    _state set ["subsAll", _chosen in [RPT_TGT, RPT_PP, RPT_FARM]];
};

switch (_control) do {
    case "t1": {_state set ["subPageVarPage", TSD_ROOT]};
    case "b2": {
        if (_report == 0) exitWith {_heli setVariable ["fza_comms_reply", !(_heli getVariable ["fza_comms_reply", true]), true]};
        if (_report != RPT_TGT) then {_state set ["rptQuery", [1, 0] select _query]};
    };
    case "b4": {if (_report == 0) then {_state set ["subPageVarPage", TSD_WPT]}};
    case "b5": {if (_report == 0) then {_state set ["subPageVarPage", TSD_RTE]}};
    case "b6": {if (_report == 0) then {_state set ["subPageVarPage", TSD_THRT]}};
};
