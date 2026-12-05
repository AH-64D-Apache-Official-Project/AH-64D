params [
    ["_scope", "own", [""]],
    ["_name", "", [""]]
];

private _trimmedName = trim _name;
if (_trimmedName isEqualTo "") exitWith {false};

if (toLower _scope isEqualTo "mission") exitWith {
    ["fza_mplanner_missionSave", ["fza_mplanner_saves_mission", "delete", _trimmedName, "", player]] call CBA_fnc_serverEvent;
    true
};

private _entries = +(profileNamespace getVariable ["fza_mplanner_saves_own", []]);
if !(_entries isEqualType []) exitWith {false};

private _index = _entries findIf {
    _x isEqualType [] && {(toLower (_x param [0, "", [""]])) isEqualTo (toLower _trimmedName)}
};
if (_index == -1) exitWith {false};
_entries deleteAt _index;

profileNamespace setVariable ["fza_mplanner_saves_own", _entries];
saveProfileNamespace;
["fza_mplanner_saves_own"] call fza_mplanner_fnc_savesChanged;

true;
