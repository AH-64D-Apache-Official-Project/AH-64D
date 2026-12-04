/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponLog

Description:
    Writes a weapon action and fire line to the RPT when the WAS debug setting
    (fza_ah64_wasDebug) is at or above its level: 1 rejections and failures,
    2 WAS takes and fire requests, 3 every shot.

Parameters:
    _level - 1 to 3
    _text  - The line

Returns:
    Nothing

Examples:
    --- Code
    [2, "WAS plt 1"] call fza_fnc_weaponLog
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_level", "_text"];

if ((missionNamespace getVariable ["fza_ah64_wasDebug", 0]) < _level) exitWith {};
diag_log text format ["fza_was,%1,%2,%3,%4", diag_frameNo, CBA_missionTime toFixed 3, clientOwner, _text];
