/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_loadoutState

Description:
    What this machine shows on an aircraft, to compare with another machine.

Parameters:
    _heli - The aircraft

Returns:
    Array: pylon magazines, rounds on each pylon, gun rounds, the gunner's weapons and
    how many pylon magazines are on the pilot's turret

Examples:
    [_heli] call fza_mplanner_fnc_loadoutState

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli"];

private _rounds = [];
for "_i" from 1 to 16 do {
    _rounds pushBack (_heli ammoOnPylon _i);
};
private _weapons = (_heli weaponsTurret [0]) apply {toLower _x};
_weapons sort true;

// getAllPylonsInfo shows a pylon's turret as changed only on the machine that changed it
private _onPilot = {(_x # 1) in [[-1], []] && {getText (configFile >> "CfgMagazines" >> (_x # 0) >> "fza_pylonType") != ""}} count magazinesAllTurrets _heli;

[(getPylonMagazines _heli) apply {toLower _x}, _rounds, _heli ammo "fza_m230", _weapons, _onPilot]
