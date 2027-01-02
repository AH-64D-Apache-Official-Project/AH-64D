/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_presetValues

Description:
    Puts the fields set in a preset over what it starts with. FM2 is the same as FM1 until it has its own frequency.

Parameters:
    _values - What it starts with, see fza_comms_fnc_preset
    _set    - [field, value] of each field set

Returns:
    Array - _values, changed

Examples:
    --- Code
    [[_heli, 1] call fza_comms_fnc_presetDefault, [[PRESET_FM1, 43.075]]] call fza_comms_fnc_presetValues
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_values", "_set"];

if !(_set isEqualType []) exitWith {_values};
private _fm2 = false;
{
    if !(_x isEqualType []) then {continue};
    _x params [["_field", -1, [0]], "_value"];
    if !(_field in [0, 1, 2, 3, 4, 5, 6, 7] && {!isNil "_value"} && {_value isEqualType (_values # _field)}) then {continue};
    _values set [_field, _value];
    if (_field == PRESET_FM2) then {_fm2 = true};
} forEach _set;
if (!_fm2) then {_values set [PRESET_FM2, _values # PRESET_FM1]};
_values
