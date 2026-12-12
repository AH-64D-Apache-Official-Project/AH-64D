/* ----------------------------------------------------------------------------
Function: fza_ihadss_fnc_tadsLosSteady

Description:
    The TADS's line of sight on the machine turning it, other than heads down
    (fza_ihadss_fnc_tadsLos), without the moments the turret is knocked off it.
    When the aircraft's attitude jumps, the turret is off its line of sight
    until it has caught up.

    With the turret locked to a point, it is where the turret would be with
    nothing knocking it: turned towards the point as the game turns it, so it
    trails a moving point, slewed or tracked, as the turret does, and at any
    rate the turret has beyond that. That rate is the median over
    TADS_STEADY_WINDOW, which keeps a lasting one, as from the aircraft's turn,
    and leaves out a knock. It eases onto the turret's own at a gimbal stop and
    while the turret is far from the point or from where it would be, until it
    has settled after either, and is the turret's own with nothing commanded.

Parameters:
    _heli      - The helicopter
    _pos       - The TADS's position, ASL
    _turretDir - The turret's line of sight

Returns:
    Unit direction

Examples:
    --- Code
    private _dir = [_heli, _pos, _turretDir] call fza_ihadss_fnc_tadsLosSteady;
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli", "_pos", "_turretDir"];

(_heli getVariable ["fza_ihadss_tadsCommand", []]) params [["_commandedAt", -10], ["_target", []]];
if (diag_frameNo - _commandedAt > 1 || {!(_target isEqualTypeArray [0, 0, 0])} || {_target vectorDistance _pos < 1}) exitWith {_turretDir};
private _cmd = _pos vectorFromTo _target;

// A gimbal stop carries the turret with the aircraft, wherever it is commanded
(_heli vectorWorldToModelVisual _turretDir) params ["_mx", "_my", "_mz"];
private _az     = _mx atan2 _my;
private _el     = asin ((_mz max -1) min 1);
private _atStop = abs _az > 120 - TADS_STEADY_STOP || {_el > 30 - TADS_STEADY_STOP} || {_el < -60 + TADS_STEADY_STOP};

// Started on the turret after any frame without it: heads down, nothing commanded, an NVS sensor or turned elsewhere
(_heli getVariable ["fza_ihadss_tadsSteady", []]) params [["_frame", -1], ["_lastTime", 0], "_lastCmd", "_lastTurret", "_would", ["_clock", 0], ["_movedAt", 0], ["_rates", []], ["_rate", [0, 0, 0]]];
if (_frame != diag_frameNo - 1) exitWith {
    _heli setVariable ["fza_ihadss_tadsSteady", [diag_frameNo, time, _cmd, _turretDir, _turretDir]];
    _turretDir
};
// By mission time, as the game turns the turret: it spreads a long frame over the two after it, at most 0.1 s in each
private _dt = ((time - _lastTime) max 0.001) min 0.1;
_clock = _clock + _dt;

if (_atStop || {_turretDir vectorDistance _cmd > TADS_STEADY_OFF} || {_turretDir vectorDistance _would > TADS_STEADY_OFF}) then {
    _movedAt = _clock;
};
// A turret slewed fast arrives faster than it turns otherwise
if (_clock - _movedAt < TADS_STEADY_SETTLE) then {
    _would = _turretDir vectorAdd ((_would vectorDiff _lastTurret) vectorMultiply ((1 - TADS_STEADY_EASE * _dt) max 0));
    _rates = [];
    _rate  = [0, 0, 0];
} else {
    // The game turns the turret by this much of its way to the last frame's command
    private _part = (TADS_TURRET_GAIN * _dt) min 1;
    if (_rates isEqualTo [] || {_clock - (_rates # -1 # 0) >= 0.015}) then {
        private _moved = _turretDir vectorDiff _lastTurret;
        _rates pushBack [_clock, (_moved vectorDiff ((_lastCmd vectorDiff _lastTurret) vectorMultiply _part)) vectorMultiply (1 / _dt)];
        while {_clock - (_rates # 0 # 0) > TADS_STEADY_WINDOW} do {_rates deleteAt 0};
        _rate  = [0, 0, 0];
        // Too few for a knock to be left out
        if (count _rates >= 5) then {
            _rate = [0, 1, 2] apply {
                private _axis   = _x;
                private _values = _rates apply {_x # 1 # _axis};
                _values sort true;
                _values # floor (count _values / 2)
            };
        };
    };
    _would = _would vectorAdd ((_lastCmd vectorDiff _would) vectorMultiply _part) vectorAdd (_rate vectorMultiply _dt);
};
_would = vectorNormalized _would;
_heli setVariable ["fza_ihadss_tadsSteady", [diag_frameNo, time, _cmd, _turretDir, _would, _clock, _movedAt, _rates, _rate]];

_would
