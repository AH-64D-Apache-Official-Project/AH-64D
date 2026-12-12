// A DTC saved by name: "own" in the player's profile, "mission" for everyone in the mission
params [["_scope", "own", [""]], ["_name", "", [""]], ["_json", "", [""]]];

_name = toUpper (_name select [0, 8]);
if (_name == "" || {_json == ""}) exitWith {};
if (_scope == "mission") exitWith {
    ["fza_mplanner_missionSave", ["fza_mplanner_dtc_mission", "save", _name, _json, player]] call CBA_fnc_serverEvent;
};

// One of each name on each map
private _saves = (profileNamespace getVariable ["fza_mplanner_dtc_own", []]) select {_x isEqualType [] && {_x isEqualTypeParams ["", ""]}};
private _index = _saves findIf {(_x # 0) == _name && {(_x param [2, worldName]) == worldName}};
private _entry = [_name, _json, worldName, profileName];
if (_index == -1) then {_saves pushBack _entry} else {_saves set [_index, _entry]};
profileNamespace setVariable ["fza_mplanner_dtc_own", _saves];
saveProfileNamespace;
["saves"] call fza_mplanner_fnc_dtcSeed;
