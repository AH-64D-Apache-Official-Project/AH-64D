[
    "fza_ah64_wasDebug",
    "SLIDER",
    [(localize "STR_FZA_AH64_SETTINGS_WAS_DEBUG"), (localize "STR_FZA_AH64_SETTINGS_WAS_DEBUG_INFO")],
    ["AH-64D Official Project", "Debug"],
    [0, 3, 0, 0],
    0
] call CBA_fnc_addSetting;

// Weapon fire (fza_fnc_weaponFireExecute): this machine's trigger press, and the aircraft it holds fire leases for
fza_weapons_trigger      = [];
fza_weapons_seq          = 0;
fza_weapons_execHelis    = [];
fza_weapons_fireRates    = createHashMap;
fza_weapons_frameTime    = 1 / 60;
fza_weapons_executeHandler = addMissionEventHandler ["EachFrame", {call fza_fnc_weaponFireExecute}];

// The pylon check for every aircraft this machine has, crewed or not: the server has those placed in Eden. A change made
// here is checked the frame after (fza_weapons_fnc_init); this also covers changes from elsewhere.
fza_weapons_pylonStuck = [objNull, 0, false];
fza_weapons_pylonCheckHandler = [{
    {
        if (local _x) then {[_x] call fza_fnc_weaponPylonCheckValid};
    } forEach (entities [["fza_ah64base"], [], false, true]);

    // Pylons still on the pilot's turret after three checks can't be moved (the aircraft and the CPG's turret are on two
    // machines): the crew is told once
    private _heli = vehicle player;
    if !(_heli isKindOf "fza_ah64base" && {player in [driver _heli, gunner _heli]}) exitWith {fza_weapons_pylonStuck = [objNull, 0, false]};
    private _onPilot = (magazinesAllTurrets _heli) findIf {
        (_x # 1) in [[-1], []] && {getText (configFile >> "CfgMagazines" >> (_x # 0) >> "fza_pylonType") != ""}
    } != -1;
    fza_weapons_pylonStuck params ["_was", "_seen", "_told"];
    if (!_onPilot || {_was != _heli}) then {_seen = 0; _told = false};
    if (_onPilot) then {_seen = _seen + 1};
    if (_seen >= 3 && {!_told}) then {
        hint localize "STR_FZA_AH64_PYLONS_ON_PILOT";
        [1, "pylons on the pilot's turret can't be moved, crew told"] call fza_fnc_weaponLog;
        _told = true;
    };
    fza_weapons_pylonStuck = [_heli, _seen, _told];
}, 1] call CBA_fnc_addPerFrameHandler;
