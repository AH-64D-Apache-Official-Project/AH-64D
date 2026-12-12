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
    private _helis = entities [["fza_ah64base"], [], false, true];
    {
        if (local _x) then {[_x] call fza_fnc_weaponPylonCheckValid};
    } forEach _helis;

    // A player CPG with nobody in the pilot's seat is given the aircraft once he has the CPG's turret, as when he takes
    // the flight controls. Arma leaves it with the server or the last pilot, and pylons only change where it and the
    // CPG's turret are local.
    if (isServer) then {
        {
            private _cpg = gunner _x;
            private _to = owner _cpg;
            if (isPlayer _cpg && {alive _cpg} && {!alive driver _x} && {owner _x != _to} && {(_x turretOwner [0]) == _to}) then {
                private _done = _x setOwner _to;
                [1, format ["aircraft handed to the CPG %1: %2", name _cpg, _done]] call fza_fnc_weaponLog;
            };
        } forEach _helis;
    };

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

fza_weapons_damageJobs = [];
fza_weapons_damagePfh  = -1;

["fza_weapons_damageApply", {
    _this call fza_weapons_fnc_damageApply;
}] call CBA_fnc_addEventHandler;
["fza_weapons_damageVehicle", {
    _this call fza_weapons_fnc_damageVehicle;
}] call CBA_fnc_addEventHandler;
