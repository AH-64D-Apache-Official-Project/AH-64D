/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponFireRate

Description:
    A weapon's rate as the crew fires it (fza_fnc_weaponFireExecute): the
    interval between slots and the shots in each, a rocket pair, and its
    magazines to count its rounds by. From the weapon's config, kept once
    read.

Parameters:
    _class - The weapon

Returns:
    [interval in seconds (0 for no timing), shots a slot, magazines in lower case]

Examples:
    --- Code
    (["fza_m230"] call fza_fnc_weaponFireRate) params ["_interval", "_shots", "_mags"]
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_class"];

_class = toLower _class;
private _rate = fza_weapons_fireRates getOrDefault [_class, []];
if (_rate isEqualTo []) then {
    private _cfg = configFile >> "CfgWeapons" >> _class;
    _rate = [getNumber (_cfg >> "fza_fireInterval"), 1 max getNumber (_cfg >> "fza_fireShots"), (getArray (_cfg >> "magazines")) apply {toLower _x}];
    fza_weapons_fireRates set [_class, _rate];
};
_rate
