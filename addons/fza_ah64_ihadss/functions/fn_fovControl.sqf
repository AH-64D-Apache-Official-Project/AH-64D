/* ----------------------------------------------------------------------------
Function: fza_ihadss_fnc_fovControl

Description:
    Controlls the zoom of the tads camera

Parameters:
    _heli - The apache

Returns:
    Nothing

Examples:
    --- Code
    [_heli] call fza_ihadss_fnc_fovControl
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli"];

// The TADS as an NVS sensor is the FLIR in wide
private _nvs = (([_heli] call fza_ihadss_fnc_tadsNvs) # 0) != NVS_MODE_OFF;
if _nvs then {
    if ((_heli getVariable ["fza_ah64_tadsSelectedSensor", "FLIR"]) != "FLIR") then {_heli setVariable ["fza_ah64_tadsSelectedSensor", "FLIR", true]};
    if ((_heli getVariable ["fza_ah64_tadsSelectedFov", 0]) != 0) then {_heli setVariable ["fza_ah64_tadsSelectedFov", 0, player == gunner _heli]};
};

// Selected FOV W/M/N/Z (0-3) to the turret optics mode. DTV has no M, so M is W; DVO has only W and N.
// The selection is corrected to one the sensor has, and the optics mode is only set when it differs.
private _sensor = _heli getVariable ["fza_ah64_tadsSelectedSensor", "FLIR"];
private _index  = ((_heli getVariable ["fza_ah64_tadsSelectedFov", 0]) max 0) min 3;

// A3TI only turns on from the DTV or DVO: the FLIR is selected while it is on, then that sensor again
if (player == gunner _heli && {!isNil "A3TI_fnc_ppEffects"}) then {
    (_heli getVariable ["fza_ihadss_a3tiFrom", []]) params [["_at", -10], ["_from", "FLIR"]];
    // Not left from before the player got back in
    private _wasOn    = time - _at < 1;
    private _selected = _sensor;
    private _state    = [];
    if (isNil {call A3TI_fnc_getA3TIVision}) then {
        if (_wasOn && {_sensor == "FLIR"} && {!_nvs}) then {_sensor = _from};
    } else {
        // The DTV or DVO was selected while it was on
        if (_wasOn && {_sensor != "FLIR"}) then {
            missionNamespace setVariable ["A3TI_FLIR_VisionMode", -1];
            call A3TI_fnc_ppEffects;
        } else {
            _state  = [time, [_sensor, _from] select _wasOn];
            _sensor = "FLIR";
        };
    };
    if (_state isNotEqualTo [] || {_at >= 0}) then {_heli setVariable ["fza_ihadss_a3tiFrom", _state]};
    if (_sensor != _selected) then {_heli setVariable ["fza_ah64_tadsSelectedSensor", _sensor, true]};
};
private _visionMode = [_heli] call fza_ihadss_fnc_getVisionMode;

private _mode = switch (true) do {
    case (_sensor == "DTV"): {
        if (_index == 1) then {_index = 0};
        [8, 9, 10, 11] select _index
    };
    case (_sensor == "DVO"): {
        _index = _index min 1;
        [12, 13] select _index
    };
    case (_visionMode == 1): {[4, 5, 6, 7] select _index};
    default {_index};
};

// The optics mode as selected, for the symbology, the video and the slew: the game's own zoom input can step the turret
// into the next sensor's modes for a frame before this sets it back
if ((_heli getVariable ["fza_ihadss_tadsOpticsMode", -1]) != _mode) then {_heli setVariable ["fza_ihadss_tadsOpticsMode", _mode]};
if (_heli getTurretOpticsMode [0] != _mode) then {_heli setTurretOpticsMode [[0], _mode]};
// Selected heads up, modes without thermal (4 on) can stay in the FLIR's, also hiding A3TI's, until another one is set
if (_mode >= 4 && {cameraView == "GUNNER"} && {player == gunner _heli} && {currentVisionMode player == 2}) then {
    _heli setTurretOpticsMode [[0], [_mode - 1, 5] select (_mode == 4)];
    _heli setTurretOpticsMode [[0], _mode];
};
if ((_heli getVariable ["fza_ah64_tadsSelectedFov", 0]) != _index) then {_heli setVariable ["fza_ah64_tadsSelectedFov", _index, player == gunner _heli]};
