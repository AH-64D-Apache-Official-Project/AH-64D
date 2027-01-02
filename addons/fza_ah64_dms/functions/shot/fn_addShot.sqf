/* ----------------------------------------------------------------------------
Function: fza_dms_fnc_addShot

Description:
    Puts a shot of the aircraft's own in the shot-at file, in place of its oldest when they are full. Those it was told of
    (fza_dms_fnc_addShotIdm) are left as they are.

Parameters:
    _heli - The helicopter
    _ident - The symbol of what was shot at
    _missile - "RF" or "SAL"
    _time - When it was launched
    _pos - Where it was shot at

Returns:
    Nothing

Examples:
    --- Code
    [_heli, "FCR_UNK_LOAL", "RF", "12:00:00", _pos] call fza_dms_fnc_addShot
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_dms\headers\constants.h"
params ["_heli", "_ident", "_missile", "_time", "_pos"];

private _file = +(_heli getVariable ["fza_dms_shotAt", []]);
while {count _file < POINT_COUNT_SHOT} do {_file pushBack -1};
private _numbers = (_file select [0, POINT_COUNT_SHOT_OWN]) apply {if (_x isEqualTo -1) then {0} else {_x # 0}};
private _slot = _numbers find (selectMin _numbers);
_file set [_slot, [selectMax _numbers + 1, _ident, _missile, _time, _pos, "OWN", 1]];
[_heli, "fza_dms_shotAt", _file] call fza_fnc_updateNetworkGlobal;
