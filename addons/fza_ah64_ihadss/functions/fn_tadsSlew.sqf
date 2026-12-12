/* ----------------------------------------------------------------------------
Function: fza_ihadss_fnc_tadsSlew

Description:
    Slews the TADS from the aim input outside the heads down sight: its picture
    on the CPG's HDU or on an MPD. In first person the game slews the turret at
    the rate of the player's own view, far too fast against a magnified
    picture, so the input is scaled by the TADS field of view instead. Without
    input the commanded line of sight is held in the world, as the game holds
    it heads down, not re-read from the turret. The gimbal's limits carry it
    with the aircraft.

Parameters:
    _heli - The helicopter

Returns:
    ASL position to lock the TADS camera to

Examples:
    --- Code
    [_heli] call fza_ihadss_fnc_tadsSlew
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli"];

private _deltaTime = ["fza_ihadss_tadsSlew"] call BIS_fnc_deltaTime;

// Commanded while slewing from where the slew's own commands have the turret by now (_at), as the game turns it, so the
// command never runs ahead of it and stops with the input. Not from the turret or its line of sight: a knock by the
// aircraft's attitude, and any drift, would go into the command and build up. Held without input. Taken from the line of
// sight again after anything else has commanded the TADS.
(_heli getVariable ["fza_ihadss_tadsSlewHold", []]) params [["_dir", []], ["_lastTarget", []], ["_at", []]];
(_heli getVariable ["fza_ihadss_tadsCommand", []]) params [["_commandedAt", -10], "", ["_asked", objNull]];
if (_dir isNotEqualTo [] && {diag_frameNo - _commandedAt <= 1} && {_asked isEqualTo _lastTarget}) then {
    _at = vectorNormalized (_at vectorAdd ((_dir vectorDiff _at) vectorMultiply ((TADS_TURRET_GAIN * _deltaTime) min 1)));
} else {
    _at  = ([_heli] call fza_ihadss_fnc_tadsLos) # 1;
    _dir = [];
    // The time since it last slewed is not time slewing: one step over it all would be held
    _deltaTime = 0;
};

// 60 deg/s at full input and unity field of view, over no more than 0.1 s of a long frame
private _fov = fza_ah64_tadsFOVs select (_heli getVariable ["fza_ihadss_tadsOpticsMode", _heli getTurretOpticsMode [0]]);
private _rate = 60 * _fov / (fza_ah64_tadsFOVs # 0) * (_deltaTime min 0.1);
if (call fza_ihadss_fnc_aimInputBlocked) then {_rate = 0};

private _inAz = inputAction "AimRight" - inputAction "AimLeft";
private _inEl = inputAction "AimUp" - inputAction "AimDown";
if (abs _inAz < 0.01) then {_inAz = 0};
if (abs _inEl < 0.01) then {_inEl = 0};
if (_rate == 0) then {_inAz = 0; _inEl = 0};

private _held = _inAz == 0 && {_inEl == 0} && {_dir isNotEqualTo []};
(_heli vectorWorldToModelVisual ([_at, _dir] select _held)) params ["_mx", "_my", "_mz"];
private _az = _mx atan2 _my;
private _el = asin ((_mz max -1) min 1);
// The turret goes no further than the limits, whatever the aircraft does
if (!_held && {abs _az > 120 || {_el > 30} || {_el < -60}}) then {
    _az = (_az max -120) min 120;
    _el = (_el max -60) min 30;
    _at = _heli vectorModelToWorldVisual ([1, _az, _el] call CBA_fnc_polar2vect);
};
private _newAz = ((_az + _inAz * _rate) max -120) min 120;
private _newEl = ((_el + _inEl * _rate) max -60) min 30;
// Left as it is while held within the limits, as taking it through the aircraft's attitude and back each frame would walk it
if (!_held || {_newAz != _az} || {_newEl != _el}) then {
    _dir = _heli vectorModelToWorldVisual ([1, _newAz, _newEl] call CBA_fnc_polar2vect);
};

private _target = (_heli modelToWorldVisualWorld (_heli selectionPosition "laserEnd")) vectorAdd (_dir vectorMultiply 5000);
_heli setVariable ["fza_ihadss_tadsSlewHold", [_dir, _target, _at]];
_target
