/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_podLaunch
Description: Fired handler, on the machine that owns the rocket. Launches a
    rocket along its pod, as it is aimed. From the CPG's views, whose LOD has no
    pylons, the game launches it along the aircraft instead.
Parameters: Schema of the "fired" event handler.
Returns: Nothing
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "", "", "", "_ammo", "_magazine", "_rocket"];

if (isNull _rocket || {!local _rocket} || {!(_ammo isKindOf ["fza_275_base", configFile >> "CfgAmmo"])}) exitWith {};

private _slot = (getPylonMagazines _heli) find _magazine;
if (_magazine == "" || {_slot == -1}) exitWith {};

private _elev = _heli animationPhase ("pylon" + str (floor (_slot / 4) + 1));
_rocket setVectorDirAndUp [
    _heli vectorModelToWorld [0, cos _elev, sin _elev],
    _heli vectorModelToWorld [0, -sin _elev, cos _elev]
];
