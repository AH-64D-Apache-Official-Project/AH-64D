/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_msgReach

Description:
    Whether data sent on a radio gets from one aircraft to another. Terrain in the way cuts the range, far more so for VHF
    and UHF than for FM.

Parameters:
    _from - The helicopter sending
    _to - The helicopter receiving
    _radio - The radio it is sent on, 0 VHF to 3 FM2

Returns:
    Boolean

Examples:
    --- Code
    [_heli, _other, 0] call fza_comms_fnc_msgReach
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_from", "_to", "_radio"];

private _start = (getPosASL _from) vectorAdd [0, 0, 3];
private _end   = (getPosASL _to) vectorAdd [0, 0, 3];
private _range = COMMS_DATA_RANGE # _radio;
if (_radio == COMMS_FM1) then {_range = COMMS_DATA_RANGE_FM1 param [_from getVariable ["fza_comms_fm1Power", COMMS_FM1_NORM], _range]};
private _distance = _start distance _end;
if (_distance > _range) exitWith {false};
_distance <= _range * (COMMS_DATA_MASKED # _radio) || {!terrainIntersectASL [_start, _end]}
