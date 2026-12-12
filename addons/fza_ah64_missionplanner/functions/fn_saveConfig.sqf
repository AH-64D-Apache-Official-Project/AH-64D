params [
    ["_scope", "own", [""]],
    ["_name", "", [""]],
    ["_stateJson", "", [""]]
];

private _trimmedName = trim _name;
if (_trimmedName isEqualTo "") exitWith {false};
if (_stateJson isEqualTo "") exitWith {false};

if (toLower _scope isEqualTo "mission") exitWith {
    ["fza_mplanner_missionSave", ["fza_mplanner_saves_mission", "save", _trimmedName, _stateJson, player]] call CBA_fnc_serverEvent;
    true
};

private _ownerUid = getPlayerUID player;
private _ownerName = name player;

private _entries = +(profileNamespace getVariable ["fza_mplanner_saves_own", []]);
if !(_entries isEqualType []) then {
    _entries = [];
};

private _idx = -1;
for "_i" from 0 to ((count _entries) - 1) do {
    private _entry = _entries # _i;
    if (_entry isEqualType [] && {(count _entry) >= 1}) then {
        private _entryName = _entry param [0, "", [""]];
        if ((toLower _entryName) isEqualTo (toLower _trimmedName)) exitWith {
            _idx = _i;
        };
    };
};

private _newEntry = [_trimmedName, _stateJson, diag_tickTime, _ownerUid, _ownerName];
if (_idx >= 0) then {
    _entries set [_idx, _newEntry];
} else {
    _entries pushBack _newEntry;
};

profileNamespace setVariable ["fza_mplanner_saves_own", _entries];
saveProfileNamespace;
["fza_mplanner_saves_own"] call fza_mplanner_fnc_savesChanged;
private _notice = format ["Saved '%1' to your profile (%2 saves).", _trimmedName, count _entries];
[createHashMapFromArray [["type", "notice"], ["text", _notice]]] call fza_mplanner_fnc_pageEvent;

true;
