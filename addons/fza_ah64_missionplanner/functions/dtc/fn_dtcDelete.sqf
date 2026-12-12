params [["_scope", "own", [""]], ["_name", "", [""]]];

if (_scope == "mission") exitWith {
    ["fza_mplanner_missionSave", ["fza_mplanner_dtc_mission", "delete", _name, "", player]] call CBA_fnc_serverEvent;
};

// That name on this map; the same name on another map stays
private _saves = (profileNamespace getVariable ["fza_mplanner_dtc_own", []]) select {
    _x isEqualType [] && {_x isEqualTypeParams ["", ""]} && {(_x # 0) != _name || {(_x param [2, worldName]) != worldName}}
};
profileNamespace setVariable ["fza_mplanner_dtc_own", _saves];
saveProfileNamespace;
["saves"] call fza_mplanner_fnc_dtcSeed;
