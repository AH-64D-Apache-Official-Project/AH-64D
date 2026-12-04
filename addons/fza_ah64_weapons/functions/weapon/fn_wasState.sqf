/* ----------------------------------------------------------------------------
Function: fza_fnc_wasState

Description:
    The weapons each crew station holds, worked out the same way on every machine
    from the two WAS records (fza_fnc_weaponActionSwitch). The gun and the missiles
    go to the later take, the CPG when taken at once; both crew stations can hold
    the rockets. A record is void once its unit is no longer in that seat.
    Worked out once a frame.

Parameters:
    _heli - The helicopter

Returns:
    [pilot's weapon, CPG's weapon, COOP, rocket driver, gun holder, missile holder],
    the seats as "plt", "cpg" or ""

Examples:
    --- Code
    ([_heli] call fza_fnc_wasState) params ["_plt", "_cpg", "_coop"];
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli"];

private _cache = _heli getVariable "fza_ah64_wasState";
if (!isNil "_cache" && {(_cache # 0) == diag_frameNo}) exitWith {_cache # 1};

private _read = {
    params ["_seat", "_unit"];
    (_heli getVariable ["fza_ah64_wasRec_" + _seat, []]) params [["_weapon", WAS_WEAPON_NONE], ["_stamp", 0], ["_by", objNull]];
    if (isNull _unit || {_by isNotEqualTo _unit} || {!(_weapon in [WAS_WEAPON_GUN, WAS_WEAPON_RKT, WAS_WEAPON_MSL])}) then {_weapon = WAS_WEAPON_NONE};
    if !(_stamp isEqualType 0) then {_stamp = 0};
    [_weapon, _stamp]
};
(["plt", driver _heli] call _read) params ["_plt", "_pltStamp"];
(["cpg", gunner _heli] call _read) params ["_cpg", "_cpgStamp"];

if (_plt == _cpg && {_plt in [WAS_WEAPON_GUN, WAS_WEAPON_MSL]}) then {
    if (_pltStamp > _cpgStamp) then {_cpg = WAS_WEAPON_NONE} else {_plt = WAS_WEAPON_NONE};
};

private _coop = _plt == WAS_WEAPON_RKT && {_cpg == WAS_WEAPON_RKT}
    && {(_heli getVariable ["fza_ah64_sight_cpg", SIGHT_HMD]) isEqualTo SIGHT_TADS}
    && {(_heli getVariable ["fza_ah64_sight_plt", SIGHT_HMD]) isEqualTo SIGHT_HMD};
private _holder = {
    switch (true) do {
        case (_plt == _this && {_cpg == _this}): {["cpg", "plt"] select (!_coop && {_pltStamp > _cpgStamp})};
        case (_cpg == _this): {"cpg"};
        case (_plt == _this): {"plt"};
        default {""};
    }
};
private _state = [_plt, _cpg, _coop, WAS_WEAPON_RKT call _holder, WAS_WEAPON_GUN call _holder, WAS_WEAPON_MSL call _holder];
_heli setVariable ["fza_ah64_wasState", [diag_frameNo, _state]];
_state
