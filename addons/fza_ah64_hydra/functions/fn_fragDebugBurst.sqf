/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_fragDebugBurst
Description: Testing only, while fza_hydra_fragDebug is on. Shows a cone
    payload's burst for HYDRA_DEBUG_LIFE: a path for each calculated fragment,
    drawn from the spread their damage uses (fza_hydra_fnc_fragDensity) and
    falling as it does, coloured from green to red by the share cover lets that
    far and ending where it lets none; rings where they start to thin out and
    where they stop; and the flights of the real ones found round the burst.
Parameters: _pos   - the burst ASL
            _axis  - the cone's direction
            _cone  - its half-angle (deg)
            _reach - how far the fragments reach (m)
            _count - calculated fragments
            _speed - (optional) their release speed (m/s), 0 straight
            _drag  - (optional) their drag (-airFriction)
Returns: Nothing
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_pos", "_axis", "_cone", "_reach", "_count", ["_speed", 0], ["_drag", 0]];

if (!hasInterface || {!(missionNamespace getVariable ["fza_hydra_fragDebug", false])}) exitWith {};

private _side = vectorNormalized (_axis vectorCrossProduct [0, 0, 1]);
if (_side isEqualTo [0, 0, 0]) then {_side = [1, 0, 0]};
private _up = _side vectorCrossProduct _axis;

private _lines = [];
{
    private _dist   = _x * _reach;
    private _radius = _dist * tan _cone;
    private _centre = _pos vectorAdd (_axis vectorMultiply _dist);
    if (_speed > 0) then {_centre = _centre vectorDiff [0, 0, HYDRA_FRAG_DROP(_dist,_speed,_drag)]};
    private _last = [];
    for "_angle" from 0 to 360 step 15 do {
        private _point = ASLToAGL (_centre vectorAdd (((_side vectorMultiply cos _angle) vectorAdd (_up vectorMultiply sin _angle)) vectorMultiply _radius));
        if (_last isNotEqualTo []) then {_lines pushBack [_last, _point, [1, 1, 1, 1]]};
        _last = _point;
    };
} forEach [HYDRA_FRAG_FULL, 1];

// [shown from, lines, real fragments as [object, positions AGL, next record]]
private _record = [time, _lines, []];
fza_hydra_debugBursts pushBack _record;
// Halfway and full reach, and how far they have fallen there
private _drops = [0.5, 1] apply {if (_speed > 0) then {HYDRA_FRAG_DROP(_x * _reach,_speed,_drag)} else {0}};
fza_hydra_debugJobs pushBack [_record, _pos, _axis, _side, _up, _cone, _reach, _count, _drops];

// The real ones are all made by the next frame
[{
    params ["_record", "_pos"];
    {
        if !(_x getVariable ["fza_hydra_debugTracked", false]) then {
            private _points = [ASLToAGL _pos, ASLToAGL getPosASLVisual _x];
            _x setVariable ["fza_hydra_debugTracked", true];
            _x setVariable ["fza_hydra_debugPoints", _points];
            // Where it ends, between records
            _x addEventHandler ["Deleted", {
                params ["_dart"];
                (_dart getVariable ["fza_hydra_debugPoints", []]) pushBack ASLToAGL getPosASLVisual _dart;
            }];
            (_record # 2) pushBack [_x, _points, time + HYDRA_DEBUG_DART_STEP];
        };
    } forEach ((ASLToAGL _pos) nearObjects ["fza_flec_cluster", HYDRA_DEBUG_DART_RANGE]);
}, [_record, _pos]] call CBA_fnc_execNextFrame;

if (fza_hydra_debugDraw == -1) then {
    fza_hydra_debugDraw = addMissionEventHandler ["Draw3D", {call fza_hydra_fnc_fragDebugDraw}];
};
if (fza_hydra_debugPfh != -1) exitWith {};
fza_hydra_debugPfh = [{
    if !(missionNamespace getVariable ["fza_hydra_fragDebug", false]) exitWith {
        fza_hydra_debugJobs = [];
        [fza_hydra_debugPfh] call CBA_fnc_removePerFrameHandler;
        fza_hydra_debugPfh = -1;
    };

    // The paths, a few hundred a frame, each as two straight pieces of its fall
    private _left = HYDRA_DEBUG_RAYS;
    while {_left > 0 && {fza_hydra_debugJobs isNotEqualTo []}} do {
        private _job = fza_hydra_debugJobs # 0;
        _job params ["_record", "_pos", "_axis", "_side", "_up", "_cone", "_reach", "_count", "_drops"];
        if (_count <= 0) then {
            fza_hydra_debugJobs deleteAt 0;
        } else {
            _job set [7, _count - 1];
            _left = _left - 1;
            // Thicker towards the middle, as fza_hydra_fnc_fragDensity weighs them
            private _theta = _cone * sqrt (1 - sqrt (1 - random 1));
            private _phi   = random 360;
            private _dir   = (_axis vectorMultiply cos _theta) vectorAdd (((_side vectorMultiply cos _phi) vectorAdd (_up vectorMultiply sin _phi)) vectorMultiply sin _theta);
            private _path  = [
                _pos,
                (_pos vectorAdd (_dir vectorMultiply (0.5 * _reach))) vectorDiff [0, 0, _drops # 0],
                (_pos vectorAdd (_dir vectorMultiply _reach)) vectorDiff [0, 0, _drops # 1]
            ];
            private _from  = _pos;
            private _pass  = 1;
            for "_i" from 1 to 2 do {
                private _end = _path # _i;
                {
                    _x params ["_hit", "", "_object", "_parent", "", ["_surface", ""]];
                    if (_object isKindOf "CAManBase" || {_parent isKindOf "CAManBase"}) then {continue};
                    (_record # 1) pushBack [ASLToAGL _from, ASLToAGL _hit, [1 - _pass, _pass, 0, 0.4]];
                    _from = _hit;
                    _pass = _pass * ([_object, _surface] call fza_hydra_fnc_coverShare);
                    if (_pass == 0) then {break};
                } forEach lineIntersectsSurfaces [_path # (_i - 1), _end, objNull, objNull, true, -1, "FIRE", "GEOM"];
                if (_pass == 0) then {break};
                (_record # 1) pushBack [ASLToAGL _from, ASLToAGL _end, [1 - _pass, _pass, 0, 0.4]];
                _from = _end;
            };
        };
    };

    // The real ones' flights
    private _flying = false;
    {
        private _until = (_x # 0) + HYDRA_DEBUG_DART_TIME;
        {
            _x params ["_dart", "_points", "_next"];
            if (isNull _dart || {time > _until}) then {continue};
            _flying = true;
            if (time >= _next) then {
                _points pushBack ASLToAGL getPosASLVisual _dart;
                _x set [2, time + HYDRA_DEBUG_DART_STEP];
            };
        } forEach (_x # 2);
    } forEach fza_hydra_debugBursts;

    if (fza_hydra_debugJobs isEqualTo [] && {!_flying}) then {
        [fza_hydra_debugPfh] call CBA_fnc_removePerFrameHandler;
        fza_hydra_debugPfh = -1;
    };
}] call CBA_fnc_addPerFrameHandler;
