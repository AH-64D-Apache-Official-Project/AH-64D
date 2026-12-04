/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponActionSwitch

Description:
    A crew station's weapon action switch (WAS). Each crew station writes only
    its own record, fza_ah64_wasRec_plt/_cpg: [weapon, stamp, unit]. A take's
    stamp is one more than either record's, so a take made after seeing the
    other crew station's wins whatever the clocks say (fza_fnc_wasState).
    WAS_WEAPON_NONE de-actions the crew station's weapon.

Parameters:
    _heli   - The helicopter to act upon
    _weapon - One of the WAS_WEAPON_xxx options in systemConstants
    _seat   - (optional, default player) The crew station, "plt"/"cpg" or a crew unit

Returns:
    Nothing

Examples:
    --- Code
    [_heli, WAS_WEAPON_GUN] call fza_fnc_weaponActionSwitch
    ---

Author:
    Mattysmith22, BradMick, Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli", "_weapon", ["_seat", player]];

_seat = [_heli, _seat] call fza_fnc_getSeat;
if (isNil "_seat") exitWith {};

private _unit  = [driver _heli, gunner _heli] select (_seat == "cpg");
private _var   = "fza_ah64_wasRec_" + _seat;
(_heli getVariable [_var, []]) params [["_current", WAS_WEAPON_NONE], ["_stamp", 0], ["_by", objNull]];
if !(_stamp isEqualType 0) then {_stamp = 0};
// Letting go of nothing, as on the ground every frame, changes nothing
if (_weapon == WAS_WEAPON_NONE && {_current isEqualTo WAS_WEAPON_NONE} && {_by isEqualTo _unit}) exitWith {};

if (_weapon == WAS_WEAPON_NONE) then {
    _heli setVariable [_var, [WAS_WEAPON_NONE, _stamp, _unit], true];
} else {
    private _other = (_heli getVariable ["fza_ah64_wasRec_" + (["cpg", "plt"] select (_seat == "cpg")), []]) param [1, 0];
    if !(_other isEqualType 0) then {_other = 0};
    _heli setVariable [_var, [_weapon, (_stamp max _other) + 1, _unit], true];
};
_heli setVariable ["fza_ah64_wasState", nil];
[2, format ["WAS %1 %2 stamp %3", _seat, _weapon, (_heli getVariable _var) # 1]] call fza_fnc_weaponLog;
