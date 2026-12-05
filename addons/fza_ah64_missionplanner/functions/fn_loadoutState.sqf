/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_loadoutState

Description:
    What this machine shows on an aircraft, to compare with another machine.

Parameters:
    _heli - The aircraft

Returns:
    Array: pylon magazines, rounds on each pylon, gun rounds and the gunner's weapons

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

[(getPylonMagazines _heli) apply {toLower _x}, _rounds, _heli ammo "fza_m230", _weapons]
