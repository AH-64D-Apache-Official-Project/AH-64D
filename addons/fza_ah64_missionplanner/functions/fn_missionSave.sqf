/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_missionSave

Description:
    Saves to the mission, or deletes from it, on the server. The server makes
    every change to the shared lists, so two players saving at once both keep
    theirs. Only its owner can overwrite or delete a loadout save.

    Run by the fza_mplanner_missionSave event.

Parameters:
    _key    - "fza_mplanner_saves_mission" or "fza_mplanner_dtc_mission"
    _action - "save" or "delete"
    _name   - Save name
    _json   - What is saved, "" to delete
    _player - Who asked

Returns:
    Nothing

Examples:
    ["fza_mplanner_missionSave", ["fza_mplanner_saves_mission", "save", "Two K and two L", _json, player]] call CBA_fnc_serverEvent

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params [
    ["_key", "", [""]],
    ["_action", "", [""]],
    ["_name", "", [""]],
    ["_json", "", [""]],
    ["_player", objNull, [objNull]]
];

private _isDtc = _key isEqualTo "fza_mplanner_dtc_mission";
if (!isServer || {isNull _player} || {_name isEqualTo ""} || {!_isDtc && {_key isNotEqualTo "fza_mplanner_saves_mission"}}) exitWith {};

// The page reads the whole list at once, so a save it can't read would hide every player's saves
if (_action isNotEqualTo "delete") then {
    private _plan = if (count _json > 100000) then {nil} else {fromJSON _json};
    if (isNil "_plan" || {!(_plan isEqualType createHashMap)}) then {_action = "unreadable"};
};
if (_action isEqualTo "unreadable") exitWith {
    ["fza_mplanner_saveAnswer", [format ["'%1' could not be read, so it was not saved to the mission.", _name], "warn", _key], _player] call CBA_fnc_targetEvent;
};

private _saves = missionNamespace getVariable [_key, []];
_saves = if (_saves isEqualType []) then {+_saves} else {[]};

// One of each name, on each map for DTCs
private _index = _saves findIf {
    _x isEqualType [] && {(toLower (_x param [0, "", [""]])) isEqualTo (toLower _name)}
        && {!_isDtc || {(_x param [2, worldName]) isEqualTo worldName}}
};
private _uid = getPlayerUID _player;
private _entry = _saves param [_index max 0, [], [[]]];
private _owner = if (_isDtc || {_index == -1}) then {""} else {_entry param [3, "", [""]]};
if (_owner != "" && {_owner != _uid}) exitWith {
    private _text = format ["Only %1 can %2 that mission save.", _entry param [4, "its owner", [""]], ["overwrite", "delete"] select (_action isEqualTo "delete")];
    ["fza_mplanner_saveAnswer", [_text, "warn", _key], _player] call CBA_fnc_targetEvent;
};

if (_action isEqualTo "delete") then {
    if (_index != -1) then {_saves deleteAt _index};
} else {
    private _new = if (_isDtc) then {[_name, _json, worldName, name _player]} else {[_name, _json, diag_tickTime, _uid, name _player]};
    if (_index == -1) then {_saves pushBack _new} else {_saves set [_index, _new]};
};

// Kept for players who join later, under the variable's name
["fza_mplanner_missionSaves", [_key, _saves], _key] call CBA_fnc_globalEventJIP;

if (_action isEqualTo "save" && {!_isDtc}) then {
    ["fza_mplanner_saveAnswer", [format ["Saved '%1' to the mission.", _name]], _player] call CBA_fnc_targetEvent;
};
