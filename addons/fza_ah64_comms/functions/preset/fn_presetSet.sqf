/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_presetSet

Description:
    Changes one thing in a preset, for the whole aircraft. Done by one machine, the one the aircraft is local to, so what
    both crew members change at once is kept. Radios already tuned to the preset stay as they are.

Parameters:
    _heli   - The helicopter
    _preset - 1 to 10
    _field  - PRESET_UNIT and so on
    _value  - The value, nil to go back to what it starts with

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 1, PRESET_VHF, 127.5] call fza_comms_fnc_presetSet
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "_preset", "_field", "_value"];

if (isNull _heli) exitWith {};
if (!local _heli) exitWith {["fza_comms_presetSet", [_heli, _preset, _field, if (isNil "_value") then {nil} else {_value}], _heli] call CBA_fnc_targetEvent};

private _name = "fza_comms_preset_" + str _preset;
private _set = (_heli getVariable [_name, []]) select {(_x # 0) != _field};
if !(isNil "_value") then {_set pushBack [_field, _value]};
_heli setVariable [_name, _set, true];
