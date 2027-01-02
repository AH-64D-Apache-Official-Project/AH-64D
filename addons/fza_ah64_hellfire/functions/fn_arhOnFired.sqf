/* ----------------------------------------------------------------------------
Function: fza_hellfire_fnc_arhOnFired
Description: Initialises the ARH seeker state at launch. Reads FCR NTS data,
    evaluates engagement constraints, computes TOF, and populates the ACE
    guidance state arrays that drive fn_arhSeekerUpdate each tick.
    seekerStateParams: [isActive, timeWhenActive, expectedTargetPos,
    calculatedSearchPos, lastTargetPollTime, lastKnownVelocity,
    lastTimeSeen, doesntHaveTarget, targetType, cachedSeekerAngle,
    dbsOffset, lastCmCheckTime, lastDecoyTime]
Parameters:
    _firedEH      - Full ACE fired-EH array
    _launchParams - ACE launch params (mutated in-place)
    _stateParams  - ACE state wrapper; index 1 holds seekerStateParams
Returns: Nothing
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_firedEH", "_launchParams", "", "", "_stateParams", "_targetData"];
_firedEH params ["_shooter","","","","","","_projectile"];
_stateParams params ["", "_seekerStateParams"];

private _heli = vehicle _shooter;

#define SCALE_METERS_KM      0.001
#define STAGE_ATTACK_TERMINAL 4

private _seekerAngle = getNumber (configFile >> "CfgAmmo" >> "fza_agm114l" >> "ace_missileguidance" >> "seekerAngle");

_heli getVariable "fza_ah64_fcrNts" params ["_targObj", "_targPos", "_fcrData", ["_handedOver", -1]];

private _handoffSource = "FCR";
// The sight of the crew station firing the missiles, which may not be this machine's
private _mslSeat = [_heli, WAS_WEAPON_MSL] call fza_fnc_wasHolder;
if (_mslSeat == "") then {_mslSeat = "cpg"};
private _sight = [_heli, "fza_ah64_sight", _mslSeat] call fza_fnc_getSeatVariable;

if (_sight == SIGHT_TADS) then {
    _handoffSource = "TADS";
    _targPos = [0, 0, 0];
    private _handoffData = _heli getVariable ["fza_ah64_tadsRfHandoffData", []];
    if (_handoffData isEqualType [] && {count _handoffData >= 1}) then {
        _targPos = _handoffData # 0;
    };
    _targObj = _heli getVariable ["fza_ah64_tadsRfHandoffLoblTarget", objNull];
    if (!isNull _targObj) then { _targPos = getPosASL _targObj; };
};

private _targSpeed = [0, speed _targObj] select (!isNull _targObj);
private _targVel   = [[0, 0, 0], velocity _targObj] select (abs _targSpeed >= FCR_LIMIT_MOVING_MIN_SPEED_KMH);
private _loblCheckLima = [_heli, [_targPos, _targSpeed, _targObj], false, _seekerAngle] call fza_hellfire_fnc_arhTargetConstraint;
private _targetType = ["UNKNOWN", (_targObj call BIS_fnc_objectType) # 1] select (!isNull _targObj);

private _attackProfile       = "hellfire_lo";
private _calculatedImpactPos = [0, 0, 0];
private _calculatedSearchPos = [0, 0, 0];
private _timeToSearch        = 9999999;
private _isActive            = false;
private _dbsOffset           = [0, 0, 0];

if (_targPos isNotEqualTo [0, 0, 0]) then {
    _targetData set [2, (getPosASL _heli) distance _targPos];
    _targetData set [3, [0, 0, 0]];
    _targetData set [4, [0, 0, 0]];

    // Seeker wake time lookup: [range_km, tof_seconds]. The HF TOF shown is fza_hellfire_fnc_tofEstimate's.
    private _hellfireTOF = [[0,0],[1,3],[2,7],[3,10],[4,14],[5,19],[6,24],[7,29],[8,36],[9,44]];
    private _rangeKm     = (_targPos distance _heli) * SCALE_METERS_KM;
    private _rangeM      = _rangeKm * 1000;

    // Shorter engagements should avoid an excessive climb arc.
    _attackProfile = ["hellfire_hi", "hellfire_lo"] select (_rangeM <= 3500);

    _timeToSearch = ([_hellfireTOF, (_rangeKm - (FCR_LIMIT_FORCE_LOBL_RANGE * SCALE_METERS_KM))] call fza_fnc_linearInterp) # 1;
    _timeToSearch = _timeToSearch max 0;

    // A mover is led: searched for where it will be at seeker wake, flown at where it will be at impact
    private _timeToImpact = ([_hellfireTOF, _rangeKm] call fza_fnc_linearInterp) # 1;
    // An FCR position is as old as the scan that made it
    private _dataAge = 0;
    if (_handoffSource == "FCR") then {
        // or, handed over by another aircraft, as that one's
        private _scanTime = if (_handedOver >= 0) then {_handedOver} else {(_heli getVariable ["fza_ah64_fcrLastScan", []]) param [2, 0]};
        if (_scanTime > 0) then {_dataAge = ((CBA_missionTime - _scanTime) max 0) min ARH_MOVER_DATA_MAX_AGE};
    };
    _calculatedSearchPos = _targPos vectorAdd (_targVel vectorMultiply (_dataAge + _timeToSearch));
    _calculatedImpactPos = _targPos vectorAdd (_targVel vectorMultiply (_dataAge + _timeToImpact));

    // DBS-style lateral bias only: keep standard attack profiles, just shape approach path.
    private _isStationary = abs _targSpeed < FCR_LIMIT_MOVING_MIN_SPEED_KMH;
    if (_isStationary && _rangeM > ARH_LOAL_LOBL_SWITCH_RANGE) then {
        // DMS/DBS mode: wake seeker 20% sooner to begin terminal acquisition earlier.
        _timeToSearch = (_timeToSearch * 0.8) max 0;
        _calculatedSearchPos = _targPos;

        private _hPos     = getPosASL _heli;
        private _toTarget = vectorNormalized [(_targPos # 0) - (_hPos # 0), (_targPos # 1) - (_hPos # 1), 0];
        private _hFwd     = [sin (getDir _heli), cos (getDir _heli), 0];
        private _crossZ   = (_hFwd # 0) * (_toTarget # 1) - (_hFwd # 1) * (_toTarget # 0);
        private _perpDir  = if (_crossZ >= 0) then {
            [_toTarget # 1, -(_toTarget # 0), 0]   // target LEFT  -> offset RIGHT
        } else {
            [-(_toTarget # 1), _toTarget # 0, 0]   // target RIGHT -> offset LEFT
        };
        private _offsetDist = (_rangeM * 0.15) min 800;
        _dbsOffset = _perpDir vectorMultiply _offsetDist;
    };
};

if (!(isNull _targObj) && _loblCheckLima # 1) then {
    _attackProfile = "hellfire";
    _isActive      = true;

    _stateParams set [2, [STAGE_ATTACK_TERMINAL, 0, [getPosASL _projectile select 2, 0]]];
};

// HF TOF from the launch conditions: the range to the target and the trajectory flown, direct when locked before launch
if (_targPos isNotEqualTo [0, 0, 0]) then {
    _firedEH params ["", "", "", "", "_ammo", "_magazine"];
    [_heli, [_ammo, _magazine, _targPos distance _heli, _attackProfile] call fza_hellfire_fnc_tofEstimate] call fza_hellfire_fnc_tofStart;
} else {
    [_heli, -1] call fza_hellfire_fnc_tofStart;
};

if (_handoffSource == "FCR") then {
    [_heli] call fza_fcr_fnc_cycleNTS;
};

// Firing dumps any cached TADS->RF handoff package; the next shot needs fresh target data.
[_heli] call fza_hellfire_fnc_tadsRfHandoffReset;

// Seeker state
_seekerStateParams set [0, _isActive];
_seekerStateParams set [1, CBA_missionTime + _timeToSearch];
_seekerStateParams set [2, _calculatedImpactPos];
_seekerStateParams set [3, _calculatedSearchPos];
_seekerStateParams set [4, 0];
_seekerStateParams set [5, _targVel];
_seekerStateParams set [6, 0];
_seekerStateParams set [7, !_isActive];
_seekerStateParams set [8, _targetType];
_seekerStateParams set [9, _seekerAngle];
_seekerStateParams set [10, _dbsOffset];
_seekerStateParams set [11, -1];
_seekerStateParams set [12, -1];

_launchParams set [3, _attackProfile];
_launchParams set [0, _targObj];

// Shot-at file
private _shotFcrData = [];
if (_handoffSource == "FCR") then {
    _shotFcrData = _fcrData;
};

[_heli, "", [dayTime, "HH:MM:SS"] call BIS_fnc_timeToString, _targPos, _shotFcrData] call fza_dms_fnc_addShotRF;
