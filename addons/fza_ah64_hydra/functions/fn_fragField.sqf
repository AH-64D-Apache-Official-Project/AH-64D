/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_fragField
Description: Server side. Works out who the fragments of a batch of bursts hit,
    a few a frame, then sends the damage. Those of a cone also hit the tyres and
    glass of vehicles; everything else has a blast of its own.
Parameters: _ammo     - CfgAmmo class of what burst
            _emitters - array of [burst position ASL, cone direction,
                        fragments per steradian, reach, and for a cone with
                        its rocket's speed their release speed and drag]
            _parents  - getShotParents of the rocket
            _duds     - duds to leave
            _scale    - share of the damage to people, default 1
Returns: Nothing
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_ammo", "_emitters", "_parents", ["_duds", 0], ["_scale", 1]];
_parents params [["_source", objNull], ["_instigator", objNull]];

private _frag  = ([_ammo] call fza_hydra_fnc_payloadConfig) # 1;
private _cone  = _frag # 1;
private _reach = selectMax (_emitters apply {_x # 3});

if (_cone == 0) then {[_emitters, _duds] call fza_hydra_fnc_dudPlace};

// A cone is searched around its middle, everything else around the burst
private _ahead   = [0, _reach / 2] select (_cone > 0);
private _radius  = [_reach, _ahead + _reach * tan _cone] select (_cone > 0);
private _centres = _emitters apply {(_x # 0) vectorAdd ((_x # 1) vectorMultiply _ahead)};
private _middle  = [0, 0, 0];
{_middle = _middle vectorAdd _x} forEach _centres;
_middle = _middle vectorMultiply (1 / count _centres);
private _spread = selectMax (_centres apply {_x vectorDistance _middle});

// An armoured car keeps them off its crew, though not a blast, unless they are turned out
private _targets = ([_middle, _spread + _radius] call fza_weapons_fnc_damageTargets) select {
    private _unit = _x # 0;
    private _veh  = vehicle _unit;
    !(_veh isKindOf "Car") || {isTurnedOut _unit} || {!([_veh] call fza_hydra_fnc_carArmoured)}
};
if (_cone > 0) then {
    {
        if !(_x isKindOf "Wheeled_APC_F") then {_targets pushBack [_x, 0]};
    } forEach ((ASLToAGL _middle) nearEntities ["Car", _spread + _radius]);
};
if (_targets isEqualTo []) exitWith {};
fza_hydra_fragJobs pushBack [_targets, _emitters, _frag, _source, _instigator, [], _scale];

if (fza_hydra_fragPfh != -1) exitWith {};
fza_hydra_fragPfh = [{
    private _left = HYDRA_FRAG_PER_FRAME;
    while {_left > 0 && {fza_hydra_fragJobs isNotEqualTo []}} do {
        (fza_hydra_fragJobs # 0) params ["_targets", "_emitters", "_frag", "_source", "_instigator", "_victims", "_scale"];
        if (_targets isEqualTo []) then {
            fza_hydra_fragJobs deleteAt 0;
            [_victims, _source, _instigator, _frag # 3] call fza_weapons_fnc_damageSend;
        } else {
            (_targets deleteAt (count _targets - 1)) params ["_target", "_exposure"];
            if (_target isKindOf "CAManBase") then {
                private _victim = [_target, _exposure, _emitters, _frag, _scale] call fza_hydra_fnc_fragUnit;
                if (_victim isNotEqualTo []) then {_victims pushBack _victim};
            } else {
                private _parts = [_target, _emitters, _frag] call fza_hydra_fnc_fragVehicle;
                if (_parts isNotEqualTo []) then {
                    ["fza_weapons_damageVehicle", [_target, _parts, _source, _instigator], _target] call CBA_fnc_targetEvent;
                };
            };
            _left = _left - 1;
        };
    };
    if (fza_hydra_fragJobs isEqualTo []) then {
        [fza_hydra_fragPfh] call CBA_fnc_removePerFrameHandler;
        fza_hydra_fragPfh = -1;
    };
}] call CBA_fnc_addPerFrameHandler;
