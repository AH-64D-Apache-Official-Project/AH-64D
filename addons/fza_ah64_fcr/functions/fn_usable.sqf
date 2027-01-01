/* ----------------------------------------------------------------------------
Function: fza_fcr_fnc_usable

Description:
    Whether the FCR can be a crew station's sight: with the radar fitted, or
    without it while the aircraft has a target handed over to it.

Parameters:
    _heli - The helicopter

Returns:
    Boolean

Examples:
    --- Code
    [_heli] call fza_fcr_fnc_usable
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli"];

_heli animationPhase "fcr_enable" == 1 || {!isNull ((_heli getVariable ["fza_ah64_fcrNts", []]) param [0, objNull])}
