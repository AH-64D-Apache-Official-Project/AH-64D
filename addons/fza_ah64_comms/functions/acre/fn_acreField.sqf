/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acreField

Description:
    One value of an ACRE channel. ACRE keeps those in locations; a hash map is read as well.

Parameters:
    _data    - The channel, or anything else when ACRE has none
    _field   - The name of the value
    _default - What to return when it isn't there or is of another type

Returns:
    The value, or the default

Examples:
    --- Code
    [_channel, "frequencyTX", -1] call fza_comms_fnc_acreField
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_data", "_field", "_default"];

private _value = _default;
if (_data isEqualType createHashMap) then {_value = _data get _field};
if (_data isEqualTypeAny [locationNull, objNull]) then {_value = _data getVariable _field};
if (isNil "_value" || {!(_value isEqualType _default)} || {_value isEqualType 0 && {!finite _value}}) exitWith {_default};
_value
