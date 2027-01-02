/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_memberFind

Description:
    Where a member is in what an aircraft keeps of each: by its aircraft, then by its subscriber ID, then by its call sign,
    as for one just planned or one that has respawned.

Parameters:
    _list     - Array of [helicopter or objNull, call sign, subscriber ID, ...]
    _member   - The helicopter, objNull when there is none
    _callSign - Its call sign
    _id       - Its subscriber ID, "" for none

Returns:
    Number, -1 when it is not in it

Examples:
    --- Code
    [_roles, _member, "GUN12", "1B"] call fza_comms_fnc_memberFind
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_list", "_member", "_callSign", "_id"];

private _at = if (isNull _member) then {-1} else {_list findIf {(_x param [0, objNull]) isEqualTo _member}};
if (_at != -1) exitWith {_at};
// One kept for another aircraft that is still there is not this one's
private _open = {
    private _holder = _x param [0, objNull];
    !(_holder isEqualType objNull) || {isNull _member} || {!alive _holder}
};
if (_id != "") then {_at = _list findIf {(_x param [2, ""]) isEqualTo _id && _open}};
if (_at != -1) exitWith {_at};
_list findIf {(_x param [1, ""]) isEqualTo _callSign && _open}
