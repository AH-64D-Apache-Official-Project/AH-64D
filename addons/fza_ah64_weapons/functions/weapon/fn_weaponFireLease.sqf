/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponFireLease

Description:
    On the machine with the turret's weapons: takes a crew station's fire
    request (fza_fnc_weaponFireSend). START and HOLD keep that trigger press's
    lease for 0.4 s more, STOP ends it; fza_fnc_weaponFireExecute fires while
    it lasts. Requests older than one already seen from that machine are
    dropped, so a late HOLD cannot start firing again.

Parameters:
    The fire request: [heli, seat, weapon, press number, "START"/"HOLD"/"STOP",
    asking machine, asking unit, hops, rounds the press may fire]

Returns:
    Nothing

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli", "_seat", "_weapon", "_seq", "_what", "_owner", "_unit", "_hops", ["_limit", 1]];

if !(_this isEqualTypeParams [objNull, "", 0, 0, "", 0, objNull, 0, 0]) exitWith {[1, format ["fire request malformed %1", _this]] call fza_fnc_weaponLog};
if (isNull _heli || {!(_seat in ["plt", "cpg"])} || {!(_weapon in [WAS_WEAPON_GUN, WAS_WEAPON_RKT, WAS_WEAPON_MSL])} || {!(_what in ["START", "HOLD", "STOP"])}) exitWith {};
if !(_heli turretLocal [0]) exitWith {
    if (_hops < 2) then {_this remoteExecCall ["fza_fnc_weaponFireForward", 2]};
};

private _leases = _heli getVariable "fza_weapons_leases";
if (isNil "_leases") then {
    _leases = createHashMap;
    _heli setVariable ["fza_weapons_leases", _leases];
};
private _seen = _heli getVariable "fza_weapons_leaseSeen";
if (isNil "_seen") then {
    _seen = createHashMap;
    _heli setVariable ["fza_weapons_leaseSeen", _seen];
};

(_seen getOrDefault [_seat, [-1, -1, false]]) params ["_seenOwner", "_seenSeq", "_stopped"];
private _same = _seenOwner == _owner;
if (_same && {_seq < _seenSeq || {_seq == _seenSeq && _stopped}}) exitWith {};

if (_what == "STOP") exitWith {
    _seen set [_seat, [_owner, _seq, true]];
    private _lease = _leases getOrDefault [_seat, []];
    if (_lease isNotEqualTo [] && {(_lease # 1) == _seq} && {(_lease # 2) == _owner}) then {
        _leases deleteAt _seat;
        [2, format ["lease STOP %1 seq %2 fired %3", _seat, _seq, _lease # 4]] call fza_fnc_weaponLog;
    };
};

private _until = diag_tickTime + 0.4;
if (_same && {_seq == _seenSeq}) exitWith {
    private _lease = _leases getOrDefault [_seat, []];
    if (_lease isNotEqualTo []) then {_lease set [3, _until]};
};

_seen set [_seat, [_owner, _seq, false]];
_leases set [_seat, [_weapon, _seq, _owner, _until, 0, _limit max 1, false, diag_tickTime, _unit]];
fza_weapons_execHelis pushBackUnique _heli;
[2, format ["lease %1 %2 %3 seq %4 limit %5 from %6", _what, _seat, _weapon, _seq, _limit, _owner]] call fza_fnc_weaponLog;
