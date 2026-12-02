/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_pylonWeapons

Description:
    Removes rocket and Hellfire weapons no pylon uses. Run it where the aircraft
    and the gunner's turret are local, in the same frame as the pylon change.

Parameters:
    _heli - The aircraft

Returns:
    Nothing

Examples:
    [_heli] call fza_mplanner_fnc_pylonWeapons

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli"];

if !(_heli turretLocal [0]) exitWith {};

private _weapons = configFile >> "CfgWeapons";
private _used = (getPylonMagazines _heli) apply {toLower getText (configFile >> "CfgMagazines" >> _x >> "pylonWeapon")};
{
    private _turret = _x;
    {
        if (!((toLower _x) in _used) && {_x isKindOf ["fza_hydra70", _weapons] || {_x isKindOf ["fza_hellfire", _weapons]}}) then {
            _heli removeWeaponTurret [_x, _turret];
        };
    } forEach (_heli weaponsTurret _turret);
} forEach [[-1], [0]];
