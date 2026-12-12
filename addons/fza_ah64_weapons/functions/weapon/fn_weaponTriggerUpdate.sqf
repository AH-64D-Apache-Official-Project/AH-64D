/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponTriggerUpdate

Description:
    Run every frame on a crew station's machine. While the trigger is held it
    renews the fire request ten times a second, so the turret's machine stops
    within its lease if this one stops asking. It stops it when the trigger is
    found let go without the release reaching fza_fnc_weaponTrigger, or the
    crew station no longer holds the weapon. A missile is asked for once the
    trigger has been held MSL_TRIGGER_HOLD; let go sooner, none is.

Parameters:
    _heli - The helicopter

Returns:
    Nothing

Examples:
    --- Code
    [_heli] call fza_fnc_weaponTriggerUpdate
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli"];

if (fza_weapons_trigger isEqualTo []) exitWith {};
fza_weapons_trigger params ["_h", "_seat", "_weapon", "_seq", "_sentAt", "_pressedAt", ["_asked", true]];
if (isNull _h) exitWith {fza_weapons_trigger = []};

// Also stopped by anything that would stop a trigger held (fza_fnc_weaponTriggerAllowed)
if (_h != _heli || {([_h, _seat] call fza_fnc_wasHeld) != _weapon} || {!([_h, false] call fza_fnc_weaponTriggerAllowed)}
    || {diag_tickTime - _pressedAt > 0.25 && {inputAction "defaultAction" <= 0}}) exitWith {
    if (_asked) then {[_h, _seat, _weapon, _seq, "STOP"] call fza_fnc_weaponFireSend};
    fza_weapons_trigger = [];
};
if (!_asked) exitWith {
    if (diag_tickTime - _pressedAt >= MSL_TRIGGER_HOLD) then {
        fza_weapons_trigger set [4, diag_tickTime];
        fza_weapons_trigger set [6, true];
        [_h, _seat, _weapon, _seq, "START"] call fza_fnc_weaponFireSend;
    };
};
if (diag_tickTime - _sentAt >= 0.1) then {
    fza_weapons_trigger set [4, diag_tickTime];
    [_h, _seat, _weapon, _seq, "HOLD"] call fza_fnc_weaponFireSend;
};
