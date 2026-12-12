/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponPylonCheckValid

Description:
    Validates the loadouts on the pylons to make sure that it is valid.

    The following checks are done:

    * Pylons on the pilot's turret (set in Eden, Zeus or a script) are moved to the CPG's
    * On any pylon, either rockets, hellfires or none are selected. If both, remove rockets
    * Ensure all rocket zones have consistent munitions types.

    Run every second for each aircraft by the machine it is local to. Pylons only change where
    the aircraft and the CPG's turret are local to one machine: with them on two, a change is
    undone, or the pylon magazines are lost on every machine. Nothing is changed while the crew's
    machines are still taking their seats at mission start, or in the first second after this
    machine got the aircraft.

Parameters:
    _heli - The helicopter to validate

Returns:
    Nothing

Examples:
Author:
    mattysmith22
---------------------------------------------------------------------------- */
#define ANY(_arr, _pred) (( _arr ) findIf ( _pred ) != -1)
#define WEP_TYPE(_mag) (if ((_mag) == "") then {""} else {getText (configFile >> "cfgMagazines" >> (_mag) >> "fza_pylonType")})
params [["_heli", objNull, [objNull]]];

if (isNull _heli || {is3DEN} || {_heli getVariable ["fza_mplanner_rearming", false]}) exitWith {};

if !(local _heli && {_heli turretLocal [0]}) exitWith {};
// At mission start the players' machines take their seats a moment after the server, and a pylon change made before
// then reaches them as they do: every pylon loses its rounds
if (isMultiplayer && {time < 5} && {[driver _heli, gunner _heli] findIf {isPlayer _x || {_x in playableUnits}} != -1}) exitWith {};
// The aircraft can go straight back, as when a pilot gets in while the server hands it to a lone CPG; a change made in
// that moment leaves the pylon magazines on both turrets
if (diag_tickTime - (_heli getVariable ["fza_weapons_localSince", -1e6]) < 1) exitWith {};

// Seen in the magazines: getAllPylonsInfo shows a pylon's turret as changed only on the machine that changed it
if ((magazinesAllTurrets _heli) findIf {(_x # 1) in [[-1], []] && {WEP_TYPE(_x # 0) != ""}} != -1) then {
    {
        _x params ["_pylId", "", "", "_pylMag", "_pylAmmo"];
        if (_pylMag != "") then {
            _heli setPylonLoadout [_pylId, _pylMag, true, [0]];
            _heli setAmmoOnPylon [_pylId, _pylAmmo];
        };
    } forEach getAllPylonsInfo _heli;
    // A pylon moved by the pilot's machine with the CPG's turret elsewhere is also put back on the CPG's turret by its
    // owner, so its magazine is on both; the one left on the pilot's turret is on no pylon
    {
        _x params ["_mag", "_path"];
        if (_path in [[-1], []] && {WEP_TYPE(_mag) != ""}) then {_heli removeMagazinesTurret [_mag, [-1]]};
    } forEach magazinesAllTurrets _heli;
    {
        if (_x isKindOf ["fza_hydra70", configFile >> "CfgWeapons"] || {_x isKindOf ["fza_hellfire", configFile >> "CfgWeapons"]}) then {
            _heli removeWeaponTurret [_x, [-1]];
        };
    } forEach (_heli weaponsTurret [-1]);
    _heli setVariable ["fza_ah64_pylonsLastCheckMags", nil];
    [1, "pylons on the pilot's turret moved to the CPG's"] call fza_fnc_weaponLog;
};

_mags = getPylonMagazines _heli;
_magTypes = _mags apply {WEP_TYPE(_x)};

if ((_heli getVariable ["fza_ah64_pylonsLastCheckMags", []]) isEqualTo _mags) exitWith {};

// On any pylon, either rockets, hellfires or none are selected. If both, remove rockets
for "_i" from 0 to 15 step 4 do {
    _primaryMagType = _magTypes # _i;
    _otherMags = [_magTypes # (_i+1), _magTypes # (_i+2), _magTypes # (_i+3)];

    switch (true) do {
        case (_primaryMagType == ""): {
            if (ANY(_otherMags,{_x != ""})) then {
                systemChat "Apache Pylon Issue: In order to load items onto a pylon, the top pylon at a minimum must be populated";
                for "_indexToClear" from 1 to 4 do {
                    _heli setPylonLoadout[_i + _indexToClear, "", false, [0]];
                };
            };
        };
        case (_primaryMagType == "hellfire"): {
            if (ANY(_otherMags,{_x == "rocket"})) then {
                systemChat "Apache Pylon Issue: Your first pylon magazine was a hellfire, all subsequent pylons must be empty or hellfires";
                for "_j" from 1 to 3 do {
                    if (_magTypes # (_i+_j) == "rocket") then {
                        _heli setPylonLoadout[_i + _j + 1, "", false, [0]];
                    };
                };
            };
        };
        case (_primaryMagType == "rocket"): {
            if (ANY(_otherMags,{_x == "hellfire"})) then {
                systemChat "Apache Pylon Issue: Your first pylon magazine was a rocket, all subsequent pylons must be empty or rockets";
                for "_j" from 1 to 3 do {
                    if (_magTypes # (_i+_j) == "hellfire") then {
                        _heli setPylonLoadout[_i + _j + 1, "", false, [0]];
                    };
                };
            };
        };
        case (_primaryMagType == "auxTank"): {
            if (ANY(_otherMags,{_x != ""})) then {
                systemChat "Apache Pylon Issue: Your first pylon magazine is an Aux Tank, all subsequent pylons must be empty";
                for "_indexToClear" from 2 to 4 do {
                    _heli setPylonLoadout[_i + _indexToClear, "", false, [0]];
                };
            };
        };
    };
};

_mags = getPylonMagazines _heli;
_magTypes = _mags apply {WEP_TYPE(_x)};
    
_zoneA = [[0, 12], "_zoneA"];
_zoneB = [[1, 13], "_zoneB"];
_zoneC = [[4, 8], "_zoneA"];
_zoneD = [[5, 9], "_zoneB"];
_zoneE = [[2, 6, 10, 14], "_zoneE"];
_rocketZones = [_zoneA, _zoneB, _zoneC, _zoneD, _zoneE];

{
    _x params ["_indices", "_suffix"];
    _zoneAmmoType = -1;
    {
        _mag = _mags # _x;
        _ammo = getText (configFile >> "CfgMagazines" >> _mag >> "ammo");
        if (_magTypes # _x == "rocket") then {
            if (_zoneAmmoType isEqualTo -1) then {
                _zoneAmmoType = _ammo;
            } else {
                if (_ammo isNotEqualTo _zoneAmmoType) then {
                    systemChat "Cannot mix rocket types within zones.";
                    _heli setPylonLoadout [_x+1, _zoneAmmoType + _suffix, false, [0]];
                };
            };
        };
    } forEach _indices;
} forEach _rocketZones;

_heli setVariable ["fza_ah64_pylonsLastCheckMags", _mags];
