/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_missionFile

Description:
    One of the current mission's files, as it is sent to another aircraft.

Parameters:
    _heli - The helicopter
    _type - MSG_AREAS, MSG_LINES or MSG_LASER, from comms.h

Returns:
    Array - the file, or [] when it holds nothing. The laser codes are [channel, code] pairs.

Examples:
    --- Code
    [_heli, "AREAS"] call fza_comms_fnc_missionFile
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_type"];

if (_type == MSG_LASER) exitWith {
    private _codes = [];
    {_codes pushBack [_x, _y]} forEach (_heli getVariable ["fza_ah64_laserChannelIndex", createHashMap]);
    _codes
};
private _file = _heli getVariable [["fza_dms_lines", "fza_dms_areas"] select (_type == MSG_AREAS), []];
[_file, []] select (_file findIf {_x isNotEqualTo -1} == -1)
