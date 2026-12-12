/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponFireExecute

Description:
    Run every frame on every machine; works only where a fire lease is held
    (fza_fnc_weaponFireLease), on the machine the turret is local to. Fires
    each lease's weapon with fireAtTarget, which keeps the turret's selection,
    while the crew station still holds the weapon, the aircraft is armed and
    the weapon is not blocked by an inhibit (fza_fnc_weaponAim). The rate is
    timed here in whole frames (fza_fnc_weaponFireRate): a slot every nearest
    whole number of frames to its interval at the average frame time, so the
    shots are evenly spaced and the rate stays close to the weapon's at any
    frame rate; the engine's own reload rounds every shot up to the next
    frame. A press fires up to its burst or salvo limit, one missile, and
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

// The average frame time the slots are spaced by; a load or a long pause is not counted in full
fza_weapons_frameTime = fza_weapons_frameTime + 0.05 * ((diag_deltaTime min 0.25) - fza_weapons_frameTime);
if (fza_weapons_execHelis isEqualTo []) exitWith {};
private _now = diag_tickTime;
private _frame = diag_frameNo;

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

        // Fired a slot at a time ([frame due, shots fired in it, frames a slot, frames owed]), shared by both crew
        // stations' presses. Frames a slot is kept until the frame rate has moved it more than half a frame, so it doesn't
        // alternate.
        ([_class] call fza_fnc_weaponFireRate) params ["_interval", "_shots", "_mags"];
        private _sched = _heli getVariable ("fza_weapons_sched_" + _kind);
        if (isNil "_sched" || {count _sched < 4}) then {
            _sched = [-1e9, 0, 0, 0];
            _heli setVariable ["fza_weapons_sched_" + _kind, _sched];
        };
        private _slotFrames = _sched # 2;
        private _ratio = _interval / fza_weapons_frameTime;
        if (abs (_ratio - _slotFrames) > 0.6) then {
            _slotFrames = [0, 1 max round _ratio] select (_interval > 0);
            _sched set [2, _slotFrames];
        };
        if (_frame < (_sched # 0)) then {continue};
        // A slot left part fired is dropped once a whole slot late
        if (_frame - (_sched # 0) > _slotFrames) then {_sched set [1, 0]};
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
        while {_frame >= (_sched # 0) && {!(_lease # 6)} && {_calls < 4}} do {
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
            private _inSlot = (_sched # 1) + 1;
            if (_inSlot >= _shots) then {
                // More than 10 % off the weapon's rate in whole frames, as at very low frame rates: the slots alternate
                // between two frame counts to keep its average
                private _next = _slotFrames;
                if (_interval > 0 && {abs (_slotFrames * fza_weapons_frameTime - _interval) > 0.1 * _interval}) then {
                    private _owed = (_sched # 3) + _ratio;
                    _next = 1 max floor _owed;
                    _sched set [3, (_owed - _next) max 0];
                };
                _sched set [0, _frame + _next];
                _inSlot = 0;
            };
            _sched set [1, _inSlot];
        };
    } forEach _leases;
    {_leases deleteAt _x} forEach _remove;
    if (count _leases == 0) then {fza_weapons_execHelis = fza_weapons_execHelis - [_heli]};
} forEach +fza_weapons_execHelis;
