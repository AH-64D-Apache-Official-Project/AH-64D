/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_memberDir

Description:
    What the MBR DIR page lists: the friendly aircraft in the mission (fza_comms_fnc_directory), then the members the DTC
    planned that are not in it yet.

Parameters:
    _heli - The helicopter

Returns:
    Array of [helicopter, call sign, subscriber ID, crew names]. One not in the mission yet has no aircraft and no crew

Examples:
    --- Code
    [_heli] call fza_comms_fnc_memberDir
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli"];

private _list = [_heli] call fza_comms_fnc_directory;
private _there = _list apply {_x # DIR_CALLSIGN};
_there pushBack (([_heli] call fza_comms_fnc_member) # MEMBER_CALLSIGN);
{
    _x params ["_callSign", "_id"];
    if !(_callSign in _there) then {_list pushBack [objNull, _callSign, _id, []]};
} forEach (_heli getVariable ["fza_comms_planned", []]);
_list
