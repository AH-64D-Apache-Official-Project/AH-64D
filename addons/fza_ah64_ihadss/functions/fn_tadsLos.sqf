/* ----------------------------------------------------------------------------
Function: fza_ihadss_fnc_tadsLos

Description:
    The TADS's position and line of sight, in the world, so that neither the
    aircraft's attitude nor how it differs between machines moves it.

    On the machine turning the TADS it is the turret's, kept steady
    (fza_ihadss_fnc_tadsLosSteady), or heads down the sight itself, which the
    game keeps steady. On the others it is towards the aim point
    that machine sent (fza_ihadss_fnc_tadsLosSend), from the TADS as it is
    here, eased between sends; the turret's as it is here before one has been
    sent, or once they stop coming. There the turret as this machine has it lags
    the line of sight, so the position is not on it: the line runs from where
    the TADS turns about, and the position is on it ahead of the whole head, so
    the turret is never in a picture's way. The direction is worked out once a frame,
    except for the sight's, read each time. Until a frame is drawn the camera
    commands still describe the last one, while the aircraft, the turret and
    the targets are already where they will be drawn: until then it is moved on
    as the turret has been since.

    The TADS is turned by the crewmember with it as their NVS sensor, else the
    CPG, else the pilot with no player CPG.

Parameters:
    _heli - The helicopter

Returns:
    [position ASL, unit direction, true on the machine turning the TADS, unit
    direction of the turret as it is here]

Examples:
    --- Code
    ([_heli] call fza_ihadss_fnc_tadsLos) params ["_pos", "_dir"];
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli"];

private _point = _heli selectionPosition "laserEnd";
private _pos   = _heli modelToWorldVisualWorld _point;
// Where the TADS turns about, the azimuth axis at the elevation axis's height, which its animation does not move; and how
// far ahead of it laserBegin, ahead of the whole head, is
private _axis  = _heli selectionPosition "osa_tads_tur";
private _pivot = _heli modelToWorldVisualWorld [_axis # 0, _axis # 1, (_heli selectionPosition "osa_tads") # 2];
private _ahead = (_heli selectionPosition "laserBegin") vectorDistance [_axis # 0, _axis # 1, (_heli selectionPosition "osa_tads") # 2];
private _place = {[_pos, _pivot vectorAdd (_dir vectorMultiply _ahead)] select (!_driving && {_ahead > 0.1})};

(_heli getVariable ["fza_ihadss_tadsLosFrame", []]) params [["_frame", -1], ["_dir", [0, 1, 0]], ["_driving", true], ["_turretDir", [0, 1, 0]], ["_sight", false], ["_turned", [0, 0, 0]]];
private _seen = {
    if (!_sight || {cameraView != "GUNNER"}) exitWith {_dir};
    // To a far point, as world positions are too coarse to take a narrow field of view's direction from a near one
    private _camera = (AGLToASL positionCameraToWorld [0, 0, 0]) vectorFromTo (AGLToASL positionCameraToWorld [0, 0, 1000]);
    if (_camera vectorDotProduct _turretDir <= cos TADS_SIGHT_OFF) exitWith {_turretDir};
    if ((missionNamespace getVariable ["fza_ah64_drawnFrame", -1]) == diag_frameNo) exitWith {_camera};
    vectorNormalized (_camera vectorAdd _turned)
};
if (_frame == diag_frameNo) exitWith {[call _place, call _seen, _driving, _turretDir]};
private _lastTurret = [[], _turretDir] select (_frame == diag_frameNo - 1);

([_heli] call fza_ihadss_fnc_tadsNvs) params ["_nvsMode", "", "_nvsUnit"];
private _nvs = _nvsMode != NVS_MODE_OFF;
_driving = if _nvs then {_nvsUnit == player} else {
    player == gunner _heli || {!isPlayer gunner _heli && {player == driver _heli || {!isPlayer driver _heli}}}
};
_sight = !_nvs && {player == gunner _heli};

// laserBegin is the TADS turret's gunBeg, ahead of laserEnd. Never checked against the TADS angles, which are set from
// this on the pilot's machine (fza_ihadss_fnc_tadsLosSend); only taken from them with the points missing
private _model = vectorNormalized ((_heli selectionPosition "laserBegin") vectorDiff _point);
if (_model isEqualTo [0, 0, 0]) then {
    _model = [1, _heli getVariable ["fza_ah64_tadsAzimuth", 0], _heli getVariable ["fza_ah64_tadsElevation", 0]] call CBA_fnc_polar2vect;
};
_turretDir = _heli vectorModelToWorldVisual _model;
_turned    = if (_lastTurret isEqualTo []) then {[0, 0, 0]} else {_turretDir vectorDiff _lastTurret};

_dir = call {
    if _driving exitWith {
        // As an NVS sensor it follows a head, not a command
        if (_nvs || {_sight && {cameraView == "GUNNER"}}) then {_turretDir} else {[_heli, _pos, _turretDir] call fza_ihadss_fnc_tadsLosSteady}
    };

    // [x, y, z, a stamp that changes with every send]
    private _packet = _heli getVariable ["fza_ah64_tadsAim", []];
    if !(_packet isEqualTypeArray [0, 0, 0, 0]) exitWith {_turretDir};
    private _aim = _packet select [0, 3];
    if (_aim vectorDistance _pivot < 1) exitWith {_turretDir};
    private _to = _pivot vectorFromTo _aim;

    // Eased from the line of sight shown to the new point over the time between sends, starting when it was last shown:
    // from now, it would never move at a frame rate below the sends'. After a gap, straight onto it.
    (_heli getVariable ["fza_ihadss_tadsLosEase", []]) params [["_easeFrame", -1], ["_stamp", -1], ["_arrivedAt", 0], ["_from", _aim], ["_startAt", 0], ["_over", 0], ["_shown", _to], ["_shownAt", 0]];
    private _now = diag_tickTime;
    if (_stamp != _packet # 3) then {
        _from      = _pivot vectorAdd (_shown vectorMultiply (_pivot vectorDistance _aim));
        _over      = ((_now - _arrivedAt) max TADS_LOS_SEND_PERIOD) min 0.1;
        _startAt   = _shownAt;
        _arrivedAt = _now;
        _stamp     = _packet # 3;
    };
    if (_easeFrame < diag_frameNo - 1) then {_over = 0};
    private _k = if (_over <= 0) then {1} else {((_now - _startAt) / _over) min 1};
    _shown = if (_k >= 1) then {_to} else {vectorNormalized (((_pivot vectorFromTo _from) vectorMultiply (1 - _k)) vectorAdd (_to vectorMultiply _k))};
    if (_shown isEqualTo [0, 0, 0]) then {_shown = _to};
    _heli setVariable ["fza_ihadss_tadsLosEase", [diag_frameNo, _stamp, _arrivedAt, _from, _startAt, _over, _shown, _now]];

    [_shown, _turretDir] select (_now - _arrivedAt > TADS_LOS_STALE)
};

_heli setVariable ["fza_ihadss_tadsLosFrame", [diag_frameNo, _dir, _driving, _turretDir, _sight, _turned]];
[call _place, call _seen, _driving, _turretDir]
