/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_podLaunch
Description: Fired handler, on the machine that owns the rocket. Launches a
    rocket along its pod, as it is aimed, with its fire mode's dispersion. From
    the CPG's views, whose LOD has no pylons, the game launches it along the
    aircraft instead.
Parameters: Schema of the "fired" event handler.
Returns: Nothing
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "_weapon", "", "_mode", "_ammo", "_magazine", "_rocket"];

if (isNull _rocket || {!local _rocket} || {!(_ammo isKindOf ["fza_275_base", configFile >> "CfgAmmo"])}) exitWith {};

private _slot = (getPylonMagazines _heli) find _magazine;
if (_magazine == "" || {_slot == -1}) exitWith {};

private _spread = deg getNumber (configFile >> "CfgWeapons" >> _weapon >> _mode >> "dispersion");
private _az     = random [-_spread, 0, _spread];
private _elev   = (_heli animationPhase ("pylon" + str (floor (_slot / 4) + 1))) + random [-_spread, 0, _spread];
_rocket setVectorDirAndUp [
    _heli vectorModelToWorld [sin _az * cos _elev, cos _az * cos _elev, sin _elev],
    _heli vectorModelToWorld [-sin _az * sin _elev, -cos _az * sin _elev, cos _elev]
];
