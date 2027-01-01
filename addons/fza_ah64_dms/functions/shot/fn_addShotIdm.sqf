/* ----------------------------------------------------------------------------
Function: fza_dms_fnc_addShotIdm

Description:
    Puts shots another aircraft has reported in the part of the shot-at file kept for them, in place of the oldest when it
    is full. One that is already in the file is left out.

Parameters:
    _heli - The helicopter
    _shots - Array of [symbol, missile type, time of launch, position]

Returns:
    Nothing

Examples:
    --- Code
    [_heli, [["FCR_UNK_LOAL", "RF", "12:00:00", _pos]]] call fza_dms_fnc_addShotIdm
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_dms\headers\constants.h"
params ["_heli", "_shots"];

private _file = +(_heli getVariable ["fza_dms_shotAt", []]);
while {count _file < POINT_COUNT_SHOT} do {_file pushBack -1};
private _known = (_file select {_x isNotEqualTo -1}) apply {_x select [2, 3]};
private _numbers = (_file select [POINT_COUNT_SHOT_OWN]) apply {if (_x isEqualTo -1) then {0} else {_x # 0}};
{
    _x params ["_ident", "_missile", "_time", "_pos"];
    if ([_missile, _time, _pos] in _known) then {continue};
    _known pushBack [_missile, _time, _pos];
    private _slot = _numbers find (selectMin _numbers);
    private _number = selectMax _numbers + 1;
    _numbers set [_slot, _number];
    _file set [POINT_COUNT_SHOT_OWN + _slot, [_number, _ident, _missile, _time, _pos, "IDM", 0]];
} forEach _shots;
[_heli, "fza_dms_shotAt", _file] call fza_fnc_updateNetworkGlobal;
