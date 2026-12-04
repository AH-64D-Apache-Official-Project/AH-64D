/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponTrigger

Description:
    The crew station's trigger, pressed or let go, on its own machine. Pressed
    holding a weapon, it asks the machine with the turret to fire it
    (fza_fnc_weaponFireSend) and keeps asking while held
    (fza_fnc_weaponTriggerUpdate); let go, it asks it to stop. A missile is
    asked for only once the trigger has been held MSL_TRIGGER_HOLD.

Parameters:
    _heli    - The helicopter
    _pressed - True when pressed

Returns:
    Nothing

Examples:
    --- Code
    [_heli, true] call fza_fnc_weaponTrigger
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli", "_pressed"];

if (fza_weapons_trigger isNotEqualTo []) then {
    fza_weapons_trigger params ["_h", "_s", "_w", "_q", "", "", ["_asked", true]];
    if (_asked) then {[_h, _s, _w, _q, "STOP"] call fza_fnc_weaponFireSend};
    fza_weapons_trigger = [];
};
if (!_pressed) exitWith {};

private _seat = [_heli] call fza_fnc_getSeat;
if (isNil "_seat") exitWith {};
private _weapon = [_heli, _seat] call fza_fnc_wasHeld;
if (_weapon == WAS_WEAPON_NONE) exitWith {};

fza_weapons_seq = fza_weapons_seq + 1;
// [aircraft, seat, weapon, seq, last sent, pressed at, asked for yet]
private _ask = _weapon != WAS_WEAPON_MSL;
fza_weapons_trigger = [_heli, _seat, _weapon, fza_weapons_seq, diag_tickTime, diag_tickTime, _ask];
if (_ask) then {[_heli, _seat, _weapon, fza_weapons_seq, "START"] call fza_fnc_weaponFireSend};
