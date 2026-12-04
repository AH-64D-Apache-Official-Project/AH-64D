/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponFireExecute

Description:
    Run every frame on every machine; works only where a fire lease is held
    (fza_fnc_weaponFireLease), on the machine the turret is local to. Fires
    each lease's weapon with fireAtTarget, which keeps the turret's selection
    and its rate of fire, while the crew station still holds the weapon, the
    aircraft is armed and the weapon is not blocked by an inhibit
    (fza_fnc_weaponAim). A press fires up to its burst or salvo limit, one
    missile, and no more than 60 s; the shots are counted from the Fired event
    (fza_fnc_weaponFireCount).

Parameters:
    None

Returns:
    Nothing

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"

if (fza_weapons_execHelis isEqualTo []) exitWith {};
private _now = diag_tickTime;

{
    private _heli = _x;
    private _leases = _heli getVariable ["fza_weapons_leases", createHashMap];
    if (!alive _heli || {!(_heli turretLocal [0])}) then {
        if (!isNull _heli) then {_heli setVariable ["fza_weapons_leases", nil]};
        fza_weapons_execHelis = fza_weapons_execHelis - [_heli];
        continue;
    };
    private _state  = [_heli] call fza_fnc_wasState;
    private _armed  = _heli getVariable ["fza_ah64_armSafeArmed", false];
    private _turret = (_heli weaponsTurret [0]) apply {toLower _x};
    private _remove = [];
    {
        private _seat  = _x;
        private _lease = _y;
        _lease params ["_weapon", "_seq", "", "_until", "", "", "_done", "_started", "_unit"];
        if (_now > _until + 2) then {_remove pushBack _seat; continue};
        if (_done || {_now > _until} || {_now - _started > 60} || {!_armed}) then {continue};
        if ((_state select (["plt", "cpg"] find _seat)) != _weapon) then {continue};
        private _kind = ["", "gun", "rkt", "msl"] select _weapon;
        // Blocked by an inhibit, or by values not yet from the weapon's present driver
        (_heli getVariable ["fza_ah64_weaponInhibit_" + _kind, []]) params ["", ["_block", 0], ["_by", ""]];
        if (_block isNotEqualTo 0 || {_by isNotEqualTo (_state select ([-1, 4, 3, 5] select _weapon))}) then {continue};

        private _class = switch (_weapon) do {
            case WAS_WEAPON_GUN: {"fza_m230"};
            case WAS_WEAPON_RKT: {_heli getVariable ["fza_ah64_selectedRocket", ""]};
            default {_heli getVariable ["fza_ah64_selectedMissile", ""]};
        };
        if !(toLower _class in _turret) then {
            private _base = ["", "fza_m230", "fza_hydra70", "fza_hellfire"] select _weapon;
            _class = (_turret select {_x isKindOf [_base, configFile >> "CfgWeapons"]}) param [0, ""];
        };
        if (_class == "") then {continue};
        if (_weapon == WAS_WEAPON_MSL) then {
            [_heli] call fza_hellfire_fnc_syncAceMissileParams;
            [_heli] call fza_fnc_weaponMissilePriority;
        };

        // Shots are counted from the Fired event (fza_fnc_weaponFireCount) against the crew station asking last
        _heli setVariable ["fza_weapons_lastCall_" + _kind, [_seat, _unit, _seq]];
        _heli fireAtTarget [objNull, _class];
    } forEach _leases;
    {_leases deleteAt _x} forEach _remove;
    if (count _leases == 0) then {fza_weapons_execHelis = fza_weapons_execHelis - [_heli]};
} forEach +fza_weapons_execHelis;
