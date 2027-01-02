/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_presetFm

Description:
    The FM frequency a preset starts with: the ground forces' (fza_comms_fnc_acrePreset), or the side's own without ACRE.

Parameters:
    _heli   - The helicopter
    _preset - 1 to 10

Returns:
    Number - MHz

Examples:
    --- Code
    [_heli, 1] call fza_comms_fnc_presetFm
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "_preset"];

private _fm = [_preset] call fza_comms_fnc_acrePreset;
if (_fm > 0) exitWith {_fm};
30 + 10 * (((([_heli] call fza_comms_fnc_side) call BIS_fnc_sideID) max 0) min 3) + _preset
