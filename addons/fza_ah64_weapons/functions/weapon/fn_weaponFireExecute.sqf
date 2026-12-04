/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponFireExecute

Description:
    Run every frame on every machine; works only where a fire lease is held
    (fza_fnc_weaponFireLease), on the machine the turret is local to. Fires
    each lease's weapon with fireAtTarget, which keeps the turret's selection,
    while the crew station still holds the weapon, the aircraft is armed and
    the weapon is not blocked by an inhibit (fza_fnc_weaponAim). The rate is
    timed here (fza_fnc_weaponFireRate), the same at any frame rate the
    engine allows, as the engine's own reload loses what is left of a frame on
    every shot. A press fires up to its burst or salvo limit, one missile, and
    no more than 60 s. A shot is counted when the call returns, from the
    turret's rounds; its Fired event credits it (fza_fnc_weaponFireCount).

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

        // Fired a slot at a time ([due at, shots fired in it]), shared by both crew stations' presses
        ([_class] call fza_fnc_weaponFireRate) params ["_interval", "_shots", "_mags"];
        private _sched = _heli getVariable ("fza_weapons_sched_" + _kind);
        if (isNil "_sched") then {
            _sched = [-1e9, 0];
            _heli setVariable ["fza_weapons_sched_" + _kind, _sched];
        };
        if (_now < (_sched # 0)) then {continue};
        // A slot left part fired is dropped once a whole interval late
        if (_now - (_sched # 0) > _interval) then {_sched set [1, 0]};
        // The shot is in the turret's rounds as soon as the call returns; its Fired event comes a frame later
        private _rounds = {
            private _n = 0;
            {
                _x params ["_mag", "_path", "_count"];
                if (_path isEqualTo [0] && {toLower _mag in _mags}) then {_n = _n + _count};
            } forEach magazinesAllTurrets _heli;
            _n
        };
        private _calls = 0;
        while {_now >= (_sched # 0) && {!(_lease # 6)} && {_calls < 4}} do {
            _calls = _calls + 1;
            private _before = call _rounds;
            _heli fireAtTarget [objNull, _class];
            if (call _rounds >= _before) exitWith {};

            private _fired = (_lease # 4) + 1;
            _lease set [4, _fired];
            if (_fired >= (_lease # 5)) then {_lease set [6, true]};
            // Who it was fired for, for its Fired event (fza_fnc_weaponFireCount)
            private _queue = _heli getVariable ("fza_weapons_shotQueue_" + _kind);
            if (isNil "_queue") then {
                _queue = [];
                _heli setVariable ["fza_weapons_shotQueue_" + _kind, _queue];
            };
            _queue pushBack [_seat, _unit, _seq];
            if (count _queue > 8) then {_queue deleteAt 0};
            // A slot's last shot makes the next due an interval after this one was, or after now when more than an
            // interval late
            private _inSlot = (_sched # 1) + 1;
            if (_inSlot >= _shots) then {
                private _due = _sched # 0;
                _sched set [0, ([_due, _now] select (_now - _due > _interval)) + _interval];
                _inSlot = 0;
            };
            _sched set [1, _inSlot];
        };
    } forEach _leases;
    {_leases deleteAt _x} forEach _remove;
    if (count _leases == 0) then {fza_weapons_execHelis = fza_weapons_execHelis - [_heli]};
} forEach +fza_weapons_execHelis;
