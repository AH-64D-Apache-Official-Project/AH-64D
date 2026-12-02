private _cat = ["AH-64D Official Project", "Mission Planner"];

// Server settings: the server's values apply to every player
["fza_mplanner_rearmMode", "LIST",
    [(localize "STR_FZA_AH64_MPLANNER_REARM_MODE"), (localize "STR_FZA_AH64_MPLANNER_REARM_MODE_DESC")],
    _cat,
    [[0, 1, 2], ["Instant", "30 Seconds", "Per Item"], 1],
    1
] call CBA_fnc_addSetting;

["fza_mplanner_noAmmoSourceRequired", "CHECKBOX",
    [(localize "STR_FZA_AH64_MPLANNER_NO_AMMO_SOURCE_REQUIRED"), (localize "STR_FZA_AH64_MPLANNER_NO_AMMO_SOURCE_REQUIRED_DESC")],
    _cat, true, 1
] call CBA_fnc_addSetting;

["fza_mplanner_noFuelSourceRequired", "CHECKBOX",
    [(localize "STR_FZA_AH64_MPLANNER_NO_FUEL_SOURCE_REQUIRED"), (localize "STR_FZA_AH64_MPLANNER_NO_FUEL_SOURCE_REQUIRED_DESC")],
    _cat, true, 1
] call CBA_fnc_addSetting;

["fza_mplanner_sourceDistance", "SLIDER",
    [(localize "STR_FZA_AH64_MPLANNER_SOURCE_DISTANCE"), (localize "STR_FZA_AH64_MPLANNER_SOURCE_DISTANCE_DESC")],
    _cat, [5, 50, 25, 0], 1
] call CBA_fnc_addSetting;

["fza_mplanner_fuelRate", "SLIDER",
    [(localize "STR_FZA_AH64_MPLANNER_FUEL_RATE"), (localize "STR_FZA_AH64_MPLANNER_FUEL_RATE_DESC")],
    _cat, [1, 50, 8, 0], 1
] call CBA_fnc_addSetting;

// The server changes the mission's saves (fza_mplanner_fnc_missionSave) and sends everyone the new list
["fza_mplanner_missionSave", {_this call fza_mplanner_fnc_missionSave}] call CBA_fnc_addEventHandler;
["fza_mplanner_missionSaves", {
    params ["_key", "_saves"];
    missionNamespace setVariable [_key, _saves];
    [_key] call fza_mplanner_fnc_savesChanged;
}] call CBA_fnc_addEventHandler;
["fza_mplanner_saveAnswer", {
    params ["_text", ["_level", ""], ["_key", ""]];
    [createHashMapFromArray [["type", "notice"], ["text", _text], ["level", _level]]] call fza_mplanner_fnc_pageEvent;
    if (_key != "") then {[_key] call fza_mplanner_fnc_savesChanged};
}] call CBA_fnc_addEventHandler;

// Whether the aircraft's owner has the gunner's turret too (fza_mplanner_fnc_applyRun)
["fza_mplanner_askReady", {
    params ["_heli", "_player"];
    ["fza_mplanner_ready", [local _heli && {_heli turretLocal [0]}], _player] call CBA_fnc_targetEvent;
}] call CBA_fnc_addEventHandler;
["fza_mplanner_ready", {
    params ["_ready"];
    fza_mplanner_ownerReady = _ready;
}] call CBA_fnc_addEventHandler;

// What another machine shows on the aircraft (fza_mplanner_fnc_applyRun)
["fza_mplanner_askState", {
    params ["_heli", "_player"];
    ["fza_mplanner_state", [[_heli] call fza_mplanner_fnc_loadoutState], _player] call CBA_fnc_targetEvent;
}] call CBA_fnc_addEventHandler;
["fza_mplanner_state", {
    params ["_state"];
    fza_mplanner_otherState = _state;
}] call CBA_fnc_addEventHandler;

// The planner can be used from outside the aircraft, so everything that changes it runs where it is local

// Fuel as a mass, made a share of the tanks fitted here, where the pylon and IAFS changes are already in.
// _done < 1 is a stopped step: that share of the way from the fuel aboard.
["fza_mplanner_setFuel", {
    params ["_heli", "_kg", ["_done", 1]];
    private _cap = [_heli] call fza_ah64_helisim_fnc_fuelCapacity;
    if (_cap <= 0) exitWith {};
    private _from = (fuel _heli) * _cap;
    private _to = (_kg min _cap) max 0;
    _heli setFuel (((_from + (_to - _from) * _done) / _cap) max 0 min 1);
    [_heli] call bmkhs_fnc_fuelSet;
}] call CBA_fnc_addEventHandler;

["fza_mplanner_setGunAmmo", {
    params ["_heli", "_rounds"];
    _heli setAmmo ["fza_m230", _rounds];
}] call CBA_fnc_addEventHandler;

// Animating magazine_set_1200 doesn't run its onPhaseChanged, so the magazine is swapped as well
["fza_mplanner_swapGunMag", {
    params ["_heli", "_phase"];
    _heli animateSource ["magazine_set_1200", _phase, true];
    [_heli, _phase] call fza_fnc_weaponSwapM230Mag;
}] call CBA_fnc_addEventHandler;

// On the gunner's turret, as fza_fnc_weaponPylonCheckValid expects
["fza_mplanner_setPylon", {
    params ["_heli", "_pylon", "_magazine", "_count"];
    _heli setPylonLoadout [_pylon, _magazine, false, [0]];
    if (_magazine != "") then {_heli setAmmoOnPylon [_pylon, _count]};
    [_heli] call fza_mplanner_fnc_pylonWeapons;
}] call CBA_fnc_addEventHandler;

["fza_mplanner_animate", {
    params ["_heli", "_source", "_phase", ["_instant", false]];
    _heli animateSource [_source, _phase, _instant];
}] call CBA_fnc_addEventHandler;

// Sent after every change, so it runs once they have all been made
["fza_mplanner_finish", {
    params ["_heli", ["_restock", true]];
    _heli setVariable ["fza_mplanner_rearming", false];
    // With the turret elsewhere, a change here would be undone
    if (_heli turretLocal [0]) then {
        [_heli] call fza_fnc_weaponPylonCheckValid;
        // The check can change pylons too
        [_heli] call fza_mplanner_fnc_pylonWeapons;
    };
    [_heli] call bmkhs_fnc_massUpdate;
    if (_restock) then {[_heli] call fza_ase_fnc_restock};
}] call CBA_fnc_addEventHandler;
