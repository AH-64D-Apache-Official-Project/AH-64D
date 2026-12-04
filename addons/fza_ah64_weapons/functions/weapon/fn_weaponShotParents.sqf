/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponShotParents

Description:
    On the server: credits a shot fired for the other crew station
    (fza_fnc_eventFired) to that crew station's unit.

Parameters:
    _projectile - The shot
    _heli       - The helicopter
    _unit       - The crew station's unit

Returns:
    Nothing

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_projectile", "_heli", "_unit"];

if (!isServer || {isNull _projectile} || {isNull _unit}) exitWith {};
_projectile setShotParents [_heli, _unit];
[3, format ["shot parents %1 to %2", typeOf _projectile, name _unit]] call fza_fnc_weaponLog;
