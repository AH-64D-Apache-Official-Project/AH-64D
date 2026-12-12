/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponInhibit

Description:
    The inhibit a crew station sees (fza_fnc_weaponAim): that of the weapon it
    holds, from the weapon's driver, or its own line of sight inhibit holding
    none.

Parameters:
    _heli - The helicopter
    _seat - (optional, default player) The crew station, "plt"/"cpg" or a crew unit

Returns:
    The inhibit, "" with none

Examples:
    --- Code
    [_heli, "plt"] call fza_fnc_weaponInhibit
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli", ["_seat", player]];

_seat = [_heli, _seat] call fza_fnc_getSeat;
if (isNil "_seat") exitWith {""};
private _weapon = [_heli, _seat] call fza_fnc_wasHeld;
if (_weapon == WAS_WEAPON_NONE) exitWith {_heli getVariable ["fza_ah64_sightInhibit_" + _seat, ""]};
(_heli getVariable ["fza_ah64_weaponInhibit_" + (["", "gun", "rkt", "msl"] select _weapon), ["", 0]]) param [0, ""]
