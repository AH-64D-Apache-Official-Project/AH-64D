/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_tsdRptDraw

Description:
    Writes the TSD's RPT page: the report chosen, its options and the members it can go to.

Parameters:
    _heli - The helicopter
    _mpdIndex - 0 left, 1 right
    _state - The TSD page's state

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 0, _state] call fza_mpd_fnc_tsdRptDraw
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_mpd\headers\mfdConstants.h"
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_mpdIndex", "_state"];

if (diag_tickTime < (_state getOrDefault ["nextDraw", 0])) exitWith {};
_state set ["nextDraw", diag_tickTime + COMMS_DRAW_INTERVAL];

private _report = _state getOrDefault ["rpt", 0];
private _query = _state getOrDefault ["rptQuery", 0];
private _option = _state getOrDefault ["rptOption", 0];
_heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_TSD_RPT_REPORT), _report];
_heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_TSD_RPT_OPTION), _option];
_heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_TSD_RPT_QUERY), _query];
_heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_TSD_RPT_REPLY), BOOLTONUM(_heli getVariable ["fza_comms_reply", true])];

// Nothing to send, nothing to press SEND for
private _ready = _query == 1 || {switch (_report) do {
    case 0: {false};
    case RPT_BDA: {([_heli, _option == RPT_ONE] call fza_comms_fnc_shots) isNotEqualTo []};
    case RPT_TGT: {([_heli, _state] call fza_mpd_fnc_tsdRptTargets) isNotEqualTo []};
    default {true};
}};
[_heli, _mpdIndex, _state, _ready] call fza_comms_fnc_subscriberDraw;
