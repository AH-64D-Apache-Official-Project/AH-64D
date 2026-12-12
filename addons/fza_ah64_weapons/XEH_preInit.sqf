fza_weapons_damageJobs = [];
fza_weapons_damagePfh  = -1;

["fza_weapons_damageApply", {
    _this call fza_weapons_fnc_damageApply;
}] call CBA_fnc_addEventHandler;
["fza_weapons_damageVehicle", {
    _this call fza_weapons_fnc_damageVehicle;
}] call CBA_fnc_addEventHandler;
