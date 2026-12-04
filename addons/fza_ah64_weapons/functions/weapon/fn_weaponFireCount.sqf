/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponFireCount

Description:
    On the machine firing for the crew stations (fza_fnc_weaponFireExecute),
    from the Fired event: counts the shot against the lease of the crew
    station that last asked for that weapon, and a rocket or missile fired for
    the pilot with a CPG aboard is credited to the pilot
    (fza_fnc_weaponShotParents).
    Counted here, as fireAtTarget also returns true while the weapon reloads.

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
(_heli getVariable ["fza_weapons_lastCall_" + _kind, []]) params [["_seat", ""], ["_unit", objNull], ["_seq", -1]];
if (_seat == "") exitWith {};

private _lease = (_heli getVariable ["fza_weapons_leases", createHashMap]) getOrDefault [_seat, []];
if (_lease isNotEqualTo [] && {(_lease # 1) == _seq}) then {
    private _fired = (_lease # 4) + 1;
    _lease set [4, _fired];
    if (_fired >= (_lease # 5)) then {_lease set [6, true]};
    if (fza_ah64_wasDebug >= 3) then {[3, format ["shot %1 %2 %3 of %4 seq %5", _seat, _weapon, _fired, _lease # 5, _seq]] call fza_fnc_weaponLog};
};

// Rockets and missiles only: the server has no copy of a gun round to credit
if (_kind != "gun" && {!isNull _unit} && {_unit != gunner _heli} && {!isNull _projectile}) then {
    [_projectile, _heli, _unit] remoteExecCall ["fza_fnc_weaponShotParents", 2];
};
