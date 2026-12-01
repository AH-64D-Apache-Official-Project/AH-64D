/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_payloadFired
Description: Fired handler, on the machine that owns the rocket. Sets a payload
    rocket's fuze from the range source it was aimed with, or the shooter's own
    until that arrives. AI have no range source, so theirs is set from the range
    to their target.
Parameters: Schema of the "fired" event handler.
Returns: Nothing
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli", "", "", "", "_ammo", "_magazine", "_rocket"];

if (isNull _rocket || {!local _rocket}) exitWith {};
(([_ammo] call fza_hydra_fnc_payloadConfig) # 0) params ["_short", "", "", "_min", "_max"];
if (_short <= 0) exitWith {};

private _parents = getShotParents _rocket;
private _launch  = getPosASL _rocket;
_rocket setVariable ["fza_hydra_payload", [_parents, [0]]];
_rocket addEventHandler ["SubmunitionCreated", {_this call fza_hydra_fnc_payloadReleased}];
// Only when it hits something, not when it bursts or runs out of time
_rocket addEventHandler ["HitPart", {
    params ["_rocket", "", "", "_pos"];
    _rocket removeEventHandler [_thisEvent, _thisEventHandler];
    if (surfaceIsWater _pos && {_pos # 2 < 1}) exitWith {};
    ["fza_hydra_impact", [_pos]] call CBA_fnc_globalEvent;
}];

private _shooter  = _parents param [1, objNull];
private _isPlayer = isPlayer _shooter;
private _fuze     = 0;
private _distance = 0;
if _isPlayer then {
    // Exact when this machine solved it, otherwise as sent by the player aiming, while they are still aboard
    (_heli getVariable ["fza_hydra_solution", [-1, [0, 0, 0], 0, "", 0]]) params ["_solvedAt", "", "_exact", "_exactAmmo", "_exactDistance"];
    (_heli getVariable ["fza_ah64_rocketFuze", []]) params [["_sentAmmo", ""], ["_sent", 0], ["_sentDistance", 0], ["_aimer", objNull]];
    switch (true) do {
        case (_exactAmmo == _ammo && {time - _solvedAt < HYDRA_FUZE_AGE}): {_fuze = _exact; _distance = _exactDistance};
        case (_sentAmmo == _ammo && {alive _aimer} && {isPlayer _aimer} && {vehicle _aimer == _heli}): {_fuze = _sent; _distance = _sentDistance};
    };
};

// Worked out here, once for a ripple
if (_fuze <= 0) then {
    (_heli getVariable ["fza_hydra_ownFuze", [-1, "", 0, 0]]) params ["_solvedAt", "_solvedAmmo", "_solved", "_solvedDistance"];
    if (_solvedAmmo == _ammo && {time - _solvedAt < HYDRA_FUZE_AGE}) exitWith {_fuze = _solved; _distance = _solvedDistance};

    private _target = objNull;
    if (!_isPlayer) then {
        _target = getAttackTarget _heli;
        if (isNull _target) then {_target = assignedTarget _shooter};
    };
    private _point = if (isNull _target) then {
        private _seat = ["cpg", _shooter] select _isPlayer;
        _launch vectorAdd ((vectorDir _rocket) vectorMultiply (([_heli, _seat] call fza_fnc_targetingRange) # 0))
    } else {
        aimPos _target
    };
    _distance = (((_launch vectorDistance _point) max _min) min _max) - _short;
    _fuze = ([_heli, _point, velocity _target, [0, 0, 0], _magazine, _distance] call fza_hydra_fnc_aimSolve) # 3;
    _heli setVariable ["fza_hydra_ownFuze", [time, _ammo, _fuze, _distance]];
};

if (_fuze > 0) then {
    [fza_hydra_fnc_fuzeBurst, [_rocket, _launch, _distance], (_fuze - HYDRA_FUZE_LEAD) max 0.1] call CBA_fnc_waitAndExecute;
};
