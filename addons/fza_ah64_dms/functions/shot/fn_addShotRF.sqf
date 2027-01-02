/* ----------------------------------------------------------------------------
Function: fza_dms_fnc_addShotRF

Description:
    Add the shot to the DMS shot list

Parameters:
    _heli - the helicopter

Returns:
    Nothing

Examples:
    [_heli, _ident, _triggerTime, _shotPos, _fcrData] call fza_dms_fnc_addShotRF;

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", ["_ident", ""], "_triggerTime", ["_shotPos", [0,0,0]], ["_fcrData", []]];

if (_ident isEqualTo "") then {
    _ident = "FCR_UNK_LOAL";

    if (_fcrData isNotEqualTo []) then {
        _ident = [_fcrData] call fza_dms_fnc_shotIdentFromFcrData;
    } else {
        if (_shotPos isNotEqualTo [0, 0, 0]) then {
            private _closestTarget = [_heli, _shotPos, 200] call fza_dms_fnc_getNearestFcrTargetData;
            if (_closestTarget isNotEqualTo []) then {
                _ident = [_closestTarget] call fza_dms_fnc_shotIdentFromFcrData;
            };
        };
    };
};

[_heli, _ident, "RF", _triggerTime, _shotPos] call fza_dms_fnc_addShot;
