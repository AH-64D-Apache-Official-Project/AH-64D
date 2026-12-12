/* ----------------------------------------------------------------------------
Function: fza_cannon_fnc_cookOff

Description:
    A round cooked off in the barrel (fza_cannon_fnc_update), run on every
    machine: the gun fails where the aircraft is local, and each player hears
    the bang and the mechanism breaking, inside the cockpit or from the
    aircraft outside.

Parameters:
    _heli - The helicopter

Returns:
    Nothing

Examples:
    --- Code
    [_heli] remoteExecCall ["fza_cannon_fnc_cookOff", 0]
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli"];

if (isNull _heli) exitWith {};
// Both crew stations track the barrel's published temperature, so both can send the same cook-off
if (time - (_heli getVariable ["fza_cannon_cookOffAt", -1e6]) < 2) exitWith {};
_heli setVariable ["fza_cannon_cookOffAt", time];
if (local _heli) then {_heli setHitPointDamage ["hit_msnEquip_gun_turret", 1]};
if (!hasInterface) exitWith {};

private _inside = vehicle player == _heli;
private _bang   = format ["fza_cannon_cookOff_%1", 1 + floor random 4];
private _metal  = format ["fza_cannon_cookOffMetal%1_%2", ["Ext", "Int"] select _inside, 1 + floor random 3];
private _play   = {
    params ["_heli", "_sound", "_inside"];
    if (isNull _heli) exitWith {};
    if (_inside) then {playSound _sound} else {_heli say3D [_sound, 800, 0.95 + random 0.1]};
};
[_heli, _bang, _inside] call _play;
[_play, [_heli, _metal, _inside], 0.12] call CBA_fnc_waitAndExecute;
