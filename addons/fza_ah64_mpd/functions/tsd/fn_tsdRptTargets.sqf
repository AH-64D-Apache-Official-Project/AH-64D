/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_tsdRptTargets

Description:
    The FCR targets the RPT page's TGT report would send: all of them, the priority ones, or those picked with the cursor.

Parameters:
    _heli - The helicopter
    _state - The TSD page's state

Returns:
    Array - of [position, type, moving]

Examples:
    --- Code
    [_heli, _state] call fza_mpd_fnc_tsdRptTargets
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
#include "\fza_ah64_mpd\headers\mfdConstants.h"
params ["_heli", "_state"];

private _targets = (_heli getVariable ["fza_ah64_fcrDisplayTargets", []]) select [0, FCR_TARGET_FILE];
_targets = switch (_state getOrDefault ["rptOption", 0]) do {
    case RPT_ALL: {_targets};
    case RPT_ONE: {_targets select [0, FCR_PAGE_NAV_PHASE_DISPLAY_TARGETS]};
    default {
        private _picks = _state getOrDefault ["rptPicks", []];
        _targets select {(_x # 3) in _picks}
    };
};
_targets apply {_x select [0, 3]}
