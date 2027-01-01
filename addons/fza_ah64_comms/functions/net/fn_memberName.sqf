/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_memberName

Description:
    The name beside a member's call sign: the suffix the crew or the DTC gave it, or the pilot's name.

Parameters:
    _heli     - The helicopter whose crew is looking
    _member   - The member's helicopter, objNull when there is none
    _callSign - The member's call sign
    _id       - The member's subscriber ID
    _crew     - Names of the member's crew (default: [])
    _length   - Most characters (default: 8)

Returns:
    String

Examples:
    --- Code
    [_heli, _member, "GUN12", "1B", ["Snow"]] call fza_comms_fnc_memberName
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_member", "_callSign", "_id", ["_crew", []], ["_length", COM_NAME_LENGTH]];

private _names = _heli getVariable ["fza_comms_names", []];
private _name = (_names param [[_names, _member, _callSign, _id] call fza_comms_fnc_memberFind, []]) param [3, toUpperANSI (_crew param [0, ""])];
trim (_name select [0, _length])
