/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_memberPlanned

Description:
    The call sign the DTC in an aircraft has for its subscriber ID, when the DTC says that its call signs are to be used.

Parameters:
    _heli - The helicopter

Returns:
    String, "" when it keeps the one it has

Examples:
    --- Code
    [_heli] call fza_comms_fnc_memberPlanned
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli"];

private _id = ([_heli] call fza_comms_fnc_member) # MEMBER_ID;
if (_id == "" || {(_heli getVariable ["fza_comms_callSigns", false]) isNotEqualTo true}) exitWith {""};
private _planned = _heli getVariable ["fza_comms_planned", []];
(_planned param [_planned findIf {(_x # 1) == _id}, []]) param [0, ""]
