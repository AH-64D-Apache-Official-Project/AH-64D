/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_payloadReleased
Description: SubmunitionCreated handler, on the machine that owns the rocket.
    A rocket with its own fragments throws them from its burst, once. Otherwise
    each submunition throws its own where it goes off, unless it is a dud.
Parameters: Schema of the "SubmunitionCreated" event handler.
Returns: Nothing
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_rocket", "_submunition", "_pos"];

(_rocket getVariable ["fza_hydra_payload", [[], [0]]]) params ["_parents", "_duds"];
private _frag = ([typeOf _rocket] call fza_hydra_fnc_payloadConfig) # 1;

if ((_frag # 0) isNotEqualTo []) exitWith {
    if (_rocket getVariable ["fza_hydra_released", false]) exitWith {};
    _rocket setVariable ["fza_hydra_released", true];
    (_frag # 4) params ["_from", "_to", "_least"];
    private _scale = linearConversion [_from, _to, _rocket getVariable ["fza_hydra_range", 0], 1, _least, true];
    private _axis  = vectorNormalized velocity _rocket;
    private _speed = vectorMagnitude velocity _rocket;
    [typeOf _rocket, _pos, _axis, _parents, 0, _scale, _speed] call fza_hydra_fnc_fragQueue;
    if ((_frag # 1) > 0 && {missionNamespace getVariable ["fza_hydra_fragDebug", false]}) then {
        (_frag # 6) params ["_added", "_drag"];
        ["fza_hydra_fragDebugBurst", [_pos, _axis, _frag # 1, _frag # 0 # 0 # 1, getNumber (configOf _rocket >> "fza_fragCount"), _speed + _added, _drag]] call CBA_fnc_globalEvent;
    };
};

[_rocket] call fza_hydra_fnc_patternNext;

if (isNull _submunition) exitWith {};
if (random 1 < HYDRA_DUD_CHANCE) exitWith {
    _duds set [0, (_duds # 0) + 1];
    deleteVehicle _submunition;
};

// The rocket's duds are placed with the next of its submunitions to go off
_submunition setVariable ["fza_hydra_payload", [_parents, _duds]];
_submunition addEventHandler ["Explode", {
    params ["_submunition", "_pos", "_velocity"];
    (_submunition getVariable ["fza_hydra_payload", [[], [0]]]) params ["_parents", "_duds"];
    private _count = _duds # 0;
    _duds set [0, 0];

    // Off the surface it hit, so that does not block the fragments
    private _origin = _pos vectorDiff ((vectorNormalized _velocity) vectorMultiply 0.5);
    _origin set [2, (_origin # 2) max (getTerrainHeightASL _origin + 0.5)];
    [typeOf _submunition, _origin, [0, 0, 0], _parents, _count] call fza_hydra_fnc_fragQueue;
}];
