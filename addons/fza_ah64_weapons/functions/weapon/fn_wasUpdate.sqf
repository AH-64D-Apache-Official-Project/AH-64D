/* ----------------------------------------------------------------------------
Function: fza_fnc_wasUpdate

Description:
    Run every frame on a crew station's machine. A crew station whose gun or
    missiles were taken by the other's later WAS gives up its own record, so
    the other letting go does not hand them back. The pilot keeps manual fire
    on only with the CPG's seat empty: the turret's weapons are fired for the
    pilot (fza_fnc_weaponFireExecute), which an empty turret cannot do without
    it, while with any CPG, AI included, it moves the shot to the pilot's
    machine, where it is not counted.

Parameters:
    _heli - The helicopter

Returns:
    Nothing

Examples:
    --- Code
    [_heli] call fza_fnc_wasUpdate
    ---

Author:
    BradMick, Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli"];

private _seat = [_heli] call fza_fnc_getSeat;
if (isNil "_seat") exitWith {};

(_heli getVariable ["fza_ah64_wasRec_" + _seat, []]) params [["_weapon", WAS_WEAPON_NONE], ["_stamp", 0], ["_by", objNull]];
if (_weapon isEqualType 0 && {_weapon != WAS_WEAPON_NONE} && {_by isEqualTo player} && {([_heli, _seat] call fza_fnc_wasHeld) == WAS_WEAPON_NONE}) then {
    _heli setVariable ["fza_ah64_wasRec_" + _seat, [WAS_WEAPON_NONE, _stamp, player], true];
    _heli setVariable ["fza_ah64_wasState", nil];
    [2, format ["WAS %1 %2 taken by the other crew station", _seat, _weapon]] call fza_fnc_weaponLog;
};

// Asked for at most twice a second, as the engine takes a moment to report it changed
if (player == driver _heli) then {
    private _manual = !alive gunner _heli;
    if (_manual != isManualFire _heli && {CBA_missionTime - (_heli getVariable ["fza_ah64_manualFireAsked", -1]) > 0.5}) then {
        _heli setVariable ["fza_ah64_manualFireAsked", CBA_missionTime];
        player action [["ManualFireCancel", "ManualFire"] select _manual, _heli];
    };
};
