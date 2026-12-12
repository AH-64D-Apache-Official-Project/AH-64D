fza_hydra_payloadConfigs = createHashMap;
fza_hydra_armourCache    = createHashMap;
fza_hydra_coverShares    = createHashMap;
fza_hydra_fragBatches    = [];
fza_hydra_fragJobs       = [];
fza_hydra_fragPfh        = -1;
fza_hydra_dudsWaiting    = [];
fza_hydra_dudsReadyAt    = -1;
fza_hydra_duds           = [];
fza_hydra_dudGroup       = grpNull;
fza_hydra_debugBursts    = [];
fza_hydra_debugUnits     = [];
fza_hydra_debugJobs      = [];
fza_hydra_debugPfh       = -1;
fza_hydra_debugDraw      = -1;

["fza_hydra_frag", {
    _this call fza_hydra_fnc_fragField;
}] call CBA_fnc_addEventHandler;

// Testing only, while fza_hydra_fragDebug is on
["fza_hydra_fragDebugBurst", {
    _this call fza_hydra_fnc_fragDebugBurst;
}] call CBA_fnc_addEventHandler;
["fza_hydra_fragDebugUnit", {
    _this call fza_hydra_fnc_fragDebugUnit;
}] call CBA_fnc_addEventHandler;

["fza_hydra_impact", {
    _this call fza_hydra_fnc_impactDust;
}] call CBA_fnc_addEventHandler;

// A Zeus module made later is given the duds there are
["ModuleCurator_F", "InitPost", {
    if (isServer) then {[fza_hydra_duds, _this] call fza_hydra_fnc_dudsToZeus};
}] call CBA_fnc_addClassEventHandler;

// A defused dud is left as an invisible mine, so once it is done both go
["ace_explosives_defuse", {
    params ["_explosive"];
    if (!isServer || {!(_explosive in fza_hydra_duds)}) exitWith {};
    [{deleteVehicle _this}, _explosive, 2] call CBA_fnc_waitAndExecute;
}] call CBA_fnc_addEventHandler;
