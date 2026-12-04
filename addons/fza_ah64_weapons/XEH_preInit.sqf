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
