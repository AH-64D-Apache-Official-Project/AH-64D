/* ----------------------------------------------------------------------------
Function: fza_fnc_wasHeld

Description:
    The weapon a crew station holds (fza_fnc_wasState).

Parameters:
    _heli - The helicopter
    _seat - (optional, default player) The crew station, "plt"/"cpg" or a crew unit

Returns:
    One of the WAS_WEAPON_xxx options in systemConstants

Examples:
    --- Code
    [_heli, "cpg"] call fza_fnc_wasHeld
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli", ["_seat", player]];

_seat = [_heli, _seat] call fza_fnc_getSeat;
if (isNil "_seat") exitWith {WAS_WEAPON_NONE};
([_heli] call fza_fnc_wasState) select (["plt", "cpg"] find _seat)
