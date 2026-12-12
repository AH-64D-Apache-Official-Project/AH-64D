/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponFireSend

Description:
    Sends a fire request to the machine with the turret's weapons
    (fza_fnc_weaponFireLease): here when the turret is local, otherwise to the
    CPG's machine, or through the server with no player CPG.

Parameters:
    _heli   - The helicopter
    _seat   - The crew station asking, "plt"/"cpg"
    _weapon - WAS_WEAPON_xxx
    _seq    - The trigger press, numbered by the asking machine
    _what   - "START", "HOLD" or "STOP"

Returns:
    Nothing

Examples:
    --- Code
    [_heli, "plt", WAS_WEAPON_RKT, 4, "START"] call fza_fnc_weaponFireSend
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli", "_seat", "_weapon", "_seq", "_what"];

// This crew station's burst limit (WPN page, set on its own machine) and the salvo; -1 and 99 are ALL
private _limit = switch (_weapon) do {
    case WAS_WEAPON_GUN: {
        private _burst = _heli getVariable ["fza_ah64_burst_limit", -1];
        [_burst, 100000] select (_burst <= 0)
    };
    case WAS_WEAPON_RKT: {
        private _salvo = _heli getVariable ["fza_ah64_rocketsalvo", 99];
        [_salvo, 100000] select (_salvo <= 0 || {_salvo >= 99})
    };
    default {1};
};
private _msg = [_heli, _seat, _weapon, _seq, _what, clientOwner, player, 0, _limit];
if (_what != "HOLD") then {[2, format ["fire %1 %2 %3 seq %4", _what, _seat, _weapon, _seq]] call fza_fnc_weaponLog};
if (_heli turretLocal [0]) exitWith {_msg call fza_fnc_weaponFireLease};
private _gunner = gunner _heli;
if (isPlayer _gunner) exitWith {_msg remoteExecCall ["fza_fnc_weaponFireLease", _gunner]};
_msg remoteExecCall ["fza_fnc_weaponFireForward", 2];
