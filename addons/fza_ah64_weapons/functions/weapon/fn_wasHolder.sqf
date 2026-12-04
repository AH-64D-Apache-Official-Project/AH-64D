/* ----------------------------------------------------------------------------
Function: fza_fnc_wasHolder

Description:
    The crew station driving a weapon (fza_fnc_wasState): the gun's or the
    missiles' holder, or the rockets' driver, the CPG in COOP.

Parameters:
    _heli   - The helicopter
    _weapon - One of the WAS_WEAPON_xxx options in systemConstants

Returns:
    "plt", "cpg", or "" when no crew station holds it

Examples:
    --- Code
    [_heli, WAS_WEAPON_MSL] call fza_fnc_wasHolder
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli", "_weapon"];

private _index = [-1, 4, 3, 5] param [_weapon, -1];
if (_index == -1) exitWith {""};
([_heli] call fza_fnc_wasState) # _index
