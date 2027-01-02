/* ----------------------------------------------------------------------------
Function: fza_dms_fnc_addShotSAL

Description:
    Add the shot to the DMS shot list

Parameters:
    _heli - the helicopter

Returns:
    Nothing

Examples:
    [_heli, _triggerTime, _shotPos, , _remoteEngagement] call fza_dms_fnc_addShotSAL;

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
#include "\fza_ah64_dms\headers\constants.h"
params ["_heli", "_triggerTime", ["_shotPos", [0,0,0]], "_remoteEngagement"];

private _ident = "FCR_UNK_LOAL";

if _remoteEngagement then {
    private _shotAtCompairArray = ((_heli getVariable "fza_dms_shotAt") select [0, POINT_COUNT_SHOT_OWN]) select {_x isNotEqualTo -1};
    if (_shotAtCompairArray isEqualTo []) exitWith {_shotPos = [0,0,0]};
    private _lastShotATFile = ([_shotAtCompairArray, [], {_x # 0}, "DESCEND"] call BIS_fnc_sortBy)#0;
    _shotPos = _lastShotATFile # 4;
};

if (_shotPos isNotEqualTo [0,0,0]) then {
    private _closestTarget = [_heli, _shotPos, 200] call fza_dms_fnc_getNearestFcrTargetData;
    if (_closestTarget isNotEqualTo []) then {
        _ident = [_closestTarget] call fza_dms_fnc_shotIdentFromFcrData;
    };
};

[_heli, _ident, "SAL", _triggerTime, _shotPos] call fza_dms_fnc_addShot;
