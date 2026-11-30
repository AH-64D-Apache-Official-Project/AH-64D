/* ----------------------------------------------------------------------------
Function: fza_ihadss_fnc_tadsCamera

Description:
    Renders a TADS picture, the DTV (fza_ah64_tadscam_dtv, monochrome) or the
    FLIR (fza_ah64_tadscam_flir, thermal white hot), from a script camera on
    the TADS, along its line of sight (fza_ihadss_fnc_tadsLos) and at its field
    of view. Script cameras, so the picture follows that line of sight rather
    than this machine's copy of the turret, and so the DTV takes a picture
    effect, which no render target can. Neither may also be a render target in
    the aircraft's config, as both would render to the same surface.

    Started while something shows the picture (fza_ihadss_fnc_r2tTexture marks
    it shown), at most one camera per picture on the machine. The camera then
    runs on its own each frame and ends itself as soon as it is not wanted,
    whatever stops it: the picture no longer shown, the aircraft or the player
    gone or dead, the player out of the aircraft, the view outside the cockpit
    and sight, the camera deleted elsewhere or by a loaded save, or the
    screen's aspect changed (its texture changes with it; a new camera
    follows).

    Placed in the world each frame, not attached: an attached camera's
    direction lags the aircraft's attitude, which swings a narrow picture by
    much of its height. Timed on mission time, so a paused game does not end
    it.

Parameters:
    _heli   - The helicopter
    _target - fza_ah64_tadscam_dtv or fza_ah64_tadscam_flir

Returns:
    Nothing

Examples:
    --- Code
    [_heli, "fza_ah64_tadscam_flir"] call fza_ihadss_fnc_tadsCamera
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
#define CAMERA_SHOWN_FOR 0.5
params [["_heli", objNull, [objNull]], ["_target", "", [""]]];

if (isNil "fza_ihadss_tadsCameras") then {fza_ihadss_tadsCameras = createHashMap};
// A loaded save can bring a camera back without its tie to the picture, leaving it black: one is started afresh
if (isNil "fza_ihadss_tadsCameraLoadedEh") then {
    fza_ihadss_tadsCameraLoadedEh = addMissionEventHandler ["Loaded", {
        {
            if (!isNull _y) then {
                _y cameraEffect ["terminate", "back", _x];
                camDestroy _y;
            };
        } forEach fza_ihadss_tadsCameras;
        fza_ihadss_tadsCameras = createHashMap;
    }];
};

private _shownAt = {(missionNamespace getVariable ["fza_ihadss_tadsShownAt", createHashMap]) getOrDefault [_this, -1e6]};

if (isNull _heli || {!alive _heli}) exitWith {};
if (!isNull (fza_ihadss_tadsCameras getOrDefault [_target, objNull])) exitWith {};
if (time - (_target call _shownAt) >= CAMERA_SHOWN_FOR) exitWith {};
// The MPDs and HDU are only seen from the cockpit or the sight; no scene is rendered for a picture nobody can see
if !(cameraView in ["INTERNAL", "GUNNER"]) exitWith {};

private _effect = switch (_target) do {
    case "fza_ah64_tadscam_dtv":  {[3, 1, 1, 1, 0, [0, 0, 0, 0], [1, 1, 1, 0], [0.299, 0.587, 0.114, 0]]};
    case "fza_ah64_tadscam_flir": {[2]};
    default {[]};
};
if (_effect isEqualTo []) exitWith {};

private _camera = "camera" camCreate (getPosATL _heli);
if (isNull _camera) exitWith {};
fza_ihadss_tadsCameras set [_target, _camera];
_camera cameraEffect ["internal", "back", _target];

// Its picture effect, re-applied now and then as a new surface can take its first frames without it; its zoom when it
// changes; its place and line of sight, upright with the aircraft. Each takes a default for anything missing.
private _update = {
    params ["_heli", "_camera", "_target", "_effect", "_state"];
    _state params ["_effectAt", "_lastFov"];
    if (time > _effectAt) then {
        _state set [0, time + 0.5];
        _target setPiPEffect _effect;
    };

    private _mode = _heli getVariable ["fza_ihadss_tadsOpticsMode", _heli getTurretOpticsMode [0]];
    private _fov  = (((missionNamespace getVariable ["fza_ah64_tadsFOVs", []]) param [_mode, 0.4]) * TADS_FLIR_SCALE(_mode)) max TADS_CAMERA_MIN_FOV;
    if (_fov != _lastFov) then {
        _state set [1, _fov];
        _camera camSetFov _fov;
        _camera camCommit 0;
    };

    ([_heli] call fza_ihadss_fnc_tadsLos) params ["_pos", "_dir"];
    private _up    = vectorUpVisual _heli;
    private _right = _dir vectorCrossProduct _up;
    // Looking straight up or down the aircraft, its own right will do
    if (vectorMagnitude _right < 1e-6) then {_right = (vectorDirVisual _heli) vectorCrossProduct _up};
    _right = vectorNormalized _right;
    _camera setPosASL _pos;
    _camera setVectorDirAndUp [_dir, _right vectorCrossProduct _dir];
};
// When the effect is next due and the FOV set, kept here as a camera does not keep variables
private _state = [-1e6, -1];
[_heli, _camera, _target, _effect, _state] call _update;

[{
    params ["_args", "_handle"];
    _args params ["_heli", "_camera", "_target", "_effect", "_aspect", "_update", "_shownAt", "_state"];
    if (isNull _camera
        || {isNull _heli}
        || {!alive _heli}
        || {!alive player}
        || {vehicle player != _heli}
        || {!(cameraView in ["INTERNAL", "GUNNER"])}
        || {(fza_ihadss_tadsCameras getOrDefault [_target, objNull]) isNotEqualTo _camera}
        || {abs ((missionNamespace getVariable ["fza_ihadss_screenAspect", _aspect]) - _aspect) > 1e-3}
        || {time - (_target call _shownAt) >= CAMERA_SHOWN_FOR}
    ) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
        if (!isNull _camera) then {
            _camera cameraEffect ["terminate", "back", _target];
            camDestroy _camera;
        };
        if ((fza_ihadss_tadsCameras getOrDefault [_target, objNull]) isEqualTo _camera) then {fza_ihadss_tadsCameras deleteAt _target};
    };
    [_heli, _camera, _target, _effect, _state] call _update;
}, 0, [_heli, _camera, _target, _effect, missionNamespace getVariable ["fza_ihadss_screenAspect", 0], _update, _shownAt, _state]] call CBA_fnc_addPerFrameHandler;
