/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponFireCount

Description:
    On the machine firing for the crew stations (fza_fnc_weaponFireExecute),
    from the Fired event, which comes a frame after the shot: a rocket or
    missile fired for the pilot with a CPG aboard is credited to the pilot
    (fza_fnc_weaponShotParents). The shots are counted where they are fired,
    and queued there in firing order for this event.

Parameters:
    _heli       - The helicopter
    _weapon     - The weapon fired
    _projectile - The shot

Returns:
    Nothing

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "_weapon", "_projectile"];

private _kind = switch (true) do {
    case (_weapon == "fza_m230"): {"gun"};
    case (_weapon isKindOf ["fza_hydra70", configFile >> "CfgWeapons"]): {"rkt"};
    case (_weapon isKindOf ["fza_hellfire", configFile >> "CfgWeapons"]): {"msl"};
    default {""};
};
if (_kind == "") exitWith {};
private _queue = _heli getVariable ["fza_weapons_shotQueue_" + _kind, []];
if (_queue isEqualTo []) exitWith {};
(_queue deleteAt 0) params ["_seat", "_unit", "_seq"];
if (fza_ah64_wasDebug >= 3) then {[3, format ["shot %1 %2 seq %3", _seat, _weapon, _seq]] call fza_fnc_weaponLog};

// Rockets and missiles only: the server has no copy of a gun round to credit
if (_kind != "gun" && {!isNull _unit} && {_unit != gunner _heli} && {!isNull _projectile}) then {
    [_projectile, _heli, _unit] remoteExecCall ["fza_fnc_weaponShotParents", 2];
};
