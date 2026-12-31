/* ----------------------------------------------------------------------------
Function: fza_ihadss_fnc_hduPictureColour

Description:
    The colour of the local crew station's HDU picture from its video
    controls. The picture is blended over the outside view, so IHADSS BRT
    scales its green and IHADSS CON how strongly it shows against the outside.

Parameters:
    _heli - The helicopter

Returns:
    [r, g, b, a]

Examples:
    --- Code
    [_heli] call fza_ihadss_fnc_hduPictureColour
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli"];

([_heli] call fza_ihadss_fnc_videoPanel) params ["_brt", "_con"];
private _green = _brt;
private _alpha = HDU_PICTURE_ALPHA_MAX * _con;
[0.1 * _green, _green, 0, _alpha]
