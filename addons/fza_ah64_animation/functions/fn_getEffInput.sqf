/* ----------------------------------------------------------------------------
Function: fza_anim_fnc_getEffInput

Description:
    Replicates bmkhs_fnc_inputGetInterp so animation visuals stay consistent
    with control positions: the input moves the control from the force-trim
    position one for one. The model is held at its stops past ±1.

Parameters:
    _input  - Raw axis input, normalised -1…+1 [Number]
    _ftTrim - Current force-trim position, normalised -1…+1 [Number]

Returns:
    Effective position, normalised -1…+1 [Number]

Author:
    FZA AH-64D Project
---------------------------------------------------------------------------- */
params ["_input", "_ftTrim"];

[_ftTrim + _input, -1.0, 1.0] call BIS_fnc_clamp
