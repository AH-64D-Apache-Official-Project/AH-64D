/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_pylonTurrets

Description:
    Puts every loaded pylon on the gunner's turret, keeping its rounds, when
    any pylon magazine is on the pilot's (set in Eden, Zeus or a script).
    Only where the aircraft and the gunner's turret are both local: with them
    on two machines, a pylon change is undone or loses the magazines.

Parameters:
    _heli - The helicopter

Returns:
    True if pylons were moved

Examples:
    [_heli] call fza_mplanner_fnc_pylonTurrets

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli"];

if !(local _heli && {_heli turretLocal [0]}) exitWith {false};
private _isPylonMag = {getText (configFile >> "CfgMagazines" >> _this >> "fza_pylonType") != ""};
// Seen in the magazines: getAllPylonsInfo shows a pylon's turret as changed only on the machine that changed it
if ((magazinesAllTurrets _heli) findIf {(_x # 1) in [[-1], []] && {(_x # 0) call _isPylonMag}} == -1) exitWith {false};

{
    _x params ["_pylon", "", "", "_magazine", "_count"];
    if (_magazine != "") then {
        _heli setPylonLoadout [_pylon, _magazine, true, [0]];
        _heli setAmmoOnPylon [_pylon, _count];
    };
} forEach getAllPylonsInfo _heli;
// A magazine or pylon weapon left on the pilot's turret is on no pylon now
{
    _x params ["_magazine", "_path"];
    if (_path in [[-1], []] && {_magazine call _isPylonMag}) then {_heli removeMagazinesTurret [_magazine, [-1]]};
} forEach magazinesAllTurrets _heli;
{
    if (_x isKindOf ["fza_hydra70", configFile >> "CfgWeapons"] || {_x isKindOf ["fza_hellfire", configFile >> "CfgWeapons"]}) then {
        _heli removeWeaponTurret [_x, [-1]];
    };
} forEach (_heli weaponsTurret [-1]);
true
