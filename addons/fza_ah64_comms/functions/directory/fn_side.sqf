/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_side

Description:
    The side an aircraft belongs to: its crew's, or its own class' side when nobody is aboard.

Parameters:
    _heli - The helicopter

Returns:
    Side

Examples:
    --- Code
    [_heli] call fza_comms_fnc_side
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli"];

private _crew = crew _heli select {alive _x};
if (_crew isEqualTo []) exitWith {[getNumber (configOf _heli >> "side")] call BIS_fnc_sideType};
side group (_crew # 0)
