/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponTriggerAction

Description:
    Adds this machine's invisible trigger action to the aircraft, bound to the
    fire button. While the player sits in either crew station the engine runs
    it instead of firing, and only when the engine would take the button
    itself. The press goes to fza_fnc_coreControlHandle; the release comes
    from the button's own event.

Parameters:
    _heli - The helicopter

Returns:
    Nothing

Examples:
    --- Code
    [_heli] call fza_fnc_weaponTriggerAction
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli"];

if (!hasInterface || {!isNil {_heli getVariable "fza_weapons_triggerAction"}}) exitWith {};

// Action code runs scheduled, so the press is taken unscheduled; a call with the button up is the menu entry, not a press
private _id = _heli addAction [
    "",
    {[{if (inputAction "defaultAction" > 0) then {["defaultAction", true] call fza_fnc_coreControlHandle}}, []] call CBA_fnc_directCall},
    nil,
    -1,
    false,
    true,
    "DefaultAction",
    "_this == player && {_this == driver _target || {_this == gunner _target}}"
];
_heli setVariable ["fza_weapons_triggerAction", _id];
