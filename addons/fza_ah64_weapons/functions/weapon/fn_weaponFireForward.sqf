/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponFireForward

Description:
    On the server: passes a fire request (fza_fnc_weaponFireSend) on to the
    machine the turret is local to. Dropped after two hops.

Parameters:
    The fire request

Returns:
    Nothing

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
if (!isServer || {!(_this isEqualTypeParams [objNull, "", 0, 0, "", 0, objNull, 0, 0])}) exitWith {};
private _msg = +_this;
private _heli = _msg # 0;
if (isNull _heli || {(_msg # 7) >= 2}) exitWith {[1, format ["fire request dropped %1", _msg select [1, 5]]] call fza_fnc_weaponLog};
_msg set [7, (_msg # 7) + 1];
if (_heli turretLocal [0]) exitWith {_msg call fza_fnc_weaponFireLease};
_msg remoteExecCall ["fza_fnc_weaponFireLease", _heli turretOwner [0]];
