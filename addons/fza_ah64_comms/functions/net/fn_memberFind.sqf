/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_memberFind

Description:
    Where a member is in what an aircraft keeps of each: by its aircraft, or by its call sign when no aircraft flying now
    has it, as for one just planned or one that has respawned.

Parameters:
    _list     - Array of [helicopter or objNull, call sign, ...]
    _member   - The helicopter, objNull when there is none
    _callSign - Its call sign

Returns:
    Number, -1 when it is not in it

Examples:
    --- Code
    [_roles, _member, "GUN12"] call fza_comms_fnc_memberFind
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_list", "_member", "_callSign"];

private _at = if (isNull _member) then {-1} else {_list findIf {(_x param [0, objNull]) isEqualTo _member}};
if (_at != -1) exitWith {_at};
_list findIf {
    private _holder = _x param [0, objNull];
    (_x param [1, ""]) isEqualTo _callSign && {!(_holder isEqualType objNull) || {isNull _member} || {!alive _holder}}
}
