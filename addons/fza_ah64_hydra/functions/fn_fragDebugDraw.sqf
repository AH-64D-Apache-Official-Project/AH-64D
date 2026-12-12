/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_fragDebugDraw
Description: Testing only. Draw3D handler for fza_hydra_fnc_fragDebugBurst and
    fza_hydra_fnc_fragDebugUnit: draws what they stored, real fragments in
    yellow, drops anything shown for HYDRA_DEBUG_LIFE, and removes itself,
    clearing everything, once fza_hydra_fragDebug is off or nothing is left.
Parameters: None
Returns: Nothing
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"

if !(missionNamespace getVariable ["fza_hydra_fragDebug", false]) then {
    fza_hydra_debugBursts = [];
    fza_hydra_debugUnits  = [];
};
private _old = time - HYDRA_DEBUG_LIFE;
if (fza_hydra_debugBursts isNotEqualTo [] && {(fza_hydra_debugBursts # 0 # 0) < _old}) then {
    fza_hydra_debugBursts = fza_hydra_debugBursts select {(_x # 0) >= _old};
};
if (fza_hydra_debugUnits isNotEqualTo [] && {(fza_hydra_debugUnits # 0 # 0) < _old}) then {
    fza_hydra_debugUnits = fza_hydra_debugUnits select {(_x # 0) >= _old};
};
if (fza_hydra_debugBursts isEqualTo [] && {fza_hydra_debugUnits isEqualTo []}) exitWith {
    removeMissionEventHandler ["Draw3D", fza_hydra_debugDraw];
    fza_hydra_debugDraw = -1;
};

// Not again in the AH-64D's render-to-texture passes (fza_fnc_coreDraw3Dscheduler)
private _heli = vehicle player;
private _rtPass = false;
if (cameraView != "GUNNER" && {_heli isKindOf "fza_ah64base"}) then {
    private _camPos = positionCameraToWorld [0, 0, 0];
    _rtPass = (missionNamespace getVariable ["fza_ah64_rtPoints_" + typeOf _heli, []]) findIf {
        _camPos distance (_heli modelToWorldVisual (_heli selectionPosition [_x, "Memory"])) < 0.25
    } != -1;
};
if _rtPass exitWith {};

{
    {drawLine3D _x} forEach (_x # 1);
    {
        private _points = _x # 1;
        for "_i" from 1 to (count _points - 1) do {
            drawLine3D [_points # (_i - 1), _points # _i, [1, 1, 0, 1]];
        };
    } forEach (_x # 2);
} forEach fza_hydra_debugBursts;

{
    _x params ["", "_unit", "_lines", "_label", "_at"];
    {drawLine3D _x} forEach _lines;
    private _where = [_unit modelToWorldVisual [0, 0, 2.2], _at] select (isNull _unit);
    drawIcon3D ["", [1, 1, 1, 1], _where, 0, 0, 0, _label, 2, 0.035, "RobotoCondensed", "center"];
} forEach fza_hydra_debugUnits;
