/* ----------------------------------------------------------------------------
Function: fza_ihadss_fnc_hadWeapon

Description:
    A crew station's high action display weapon fields, as the IHADSS and the
    FCR page show them. Weapon control: the weapon the opposite crew station
    has actioned, COOP with both on rockets in COOP. Weapon status: this crew
    station's own weapon.

Parameters:
    _heli - The helicopter
    _seat - The crew station, "plt" or "cpg"
    _msl  - (optional) The Hellfire constraints (fza_ihadss_fnc_htmlConstraints),
            when already worked out

Returns:
    [weapon control, weapon status]

Examples:
    --- Code
    ([_heli, "cpg"] call fza_ihadss_fnc_hadWeapon) params ["_wpnCtl", "_wpnStat"]
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
#include "\bmkhs_helisim\functions\core\core.hpp"
#include "\bmkhs_helisim\functions\systems\systems.hpp"
params ["_heli", "_seat", "_msl"];

private _isPilot = _seat == "plt";
private _was     = [_heli, _seat] call fza_fnc_wasHeld;
private _oppWas  = [_heli, ["plt", "cpg"] select _isPilot] call fza_fnc_wasHeld;
private _wpnCtl  = ["", (["P", "C"] select _isPilot) + (["", "GUN", "RKT", "MSL"] select _oppWas)] select (_oppWas != WAS_WEAPON_NONE);
if (([_heli] call fza_fnc_wasState) # 2) then {_wpnCtl = "COOP"};

private _wpnStat = "";
switch (_was) do {
    case WAS_WEAPON_GUN: {
        _wpnStat = format ["ROUNDS %1", _heli ammo "fza_m230"];
        // The ammunition feed failed is a jam
        private _gunJam    = _heli getHitPointDamage "hit_msnEquip_magAndRobbie" > SYS_WPN_DMG_THRESH && _heli animationPhase "magazine_set_1200" == 1;
        private _gunFailed = _gunJam
            || {_heli getHitPointDamage "hit_msnEquip_gun_turret" > SYS_WPN_DMG_THRESH}
            || {(_heli getVariable ["bmkhs_utilLevel_pct", 1]) < SYS_HYD_MIN_LVL}
            || {(_heli getVariable ["bmkhs_utilHydPsi", 3000]) < SYS_MIN_HYD_PSI};
        if (_gunFailed) then {_wpnStat = ["GUN FAIL", "GUN JAM"] select _gunJam};
    };
    case WAS_WEAPON_RKT: {
        private _curAmmo   = getText (configFile >> "CfgWeapons" >> (_heli getVariable ["fza_ah64_selectedRocket", ""]) >> "fza_ammoType");
        private _rktCode   = getText (configFile >> "CfgAmmo" >> _curAmmo >> "fza_shortCode");
        private _inventory = [_heli] call fza_fnc_weaponRocketInventory;
        private _invIndex  = _inventory findIf {_x isNotEqualTo [] && {_x # 0 == _curAmmo}};
        private _qty       = 0;
        if (_invIndex != -1) then {_qty = (_inventory # _invIndex) # 1};
        _wpnStat = format ["%1 NORM %2", _rktCode, _qty];
        private _total = 0;
        {if (_x isNotEqualTo []) then {_total = _total + (_x # 1)}} forEach _inventory;
        if (_total == 0) then {_wpnStat = "NO ROCKETS"};
        // RKT TOF=NN until the last volley launched arrives
        private _rtof = (_heli getVariable ["fza_ah64_rocketTofEnd", -1]) - CBA_missionTime;
        if (_rtof > 0) then {
            _wpnStat = "RKT TOF=" + ([str (ceil _rtof), "00"] call fza_fnc_padString);
        };
    };
    case WAS_WEAPON_MSL: {
        // The trajectory and this crew station's missile MODE. RF has no trajectory: LOBL when the constraints box
        // shows it, otherwise defaulted to LOAL
        private _traj = _heli getVariable ["fza_ah64_hellfireTrajectory", "LO"];
        if ((_heli getVariable ["fza_ah64_selectedMissile", ""]) == "fza_agm114l_wep") then {
            if (isNil "_msl") then {_msl = [_heli] call fza_ihadss_fnc_htmlConstraints};
            _traj = ["LOAL", "LOBL"] select (_msl param [2, false]);
        };
        _wpnStat = _traj + " " + (_heli getVariable ["fza_ah64_mslMode_" + _seat, MSL_MODE_NORM]);
        // Shared by both crew stations (fza_hellfire_fnc_tofStart); each drops the missiles that have arrived from its own copy
        private _tofList = _heli getVariable ["fza_ah64_tofCountDown", []];
        private _pending = _tofList select {_x isEqualType [] && {(_x # 0) > CBA_missionTime}};
        if (count _pending != count _tofList) then {
            _heli setVariable ["fza_ah64_tofCountDown", _pending];
        };
        if (_pending isNotEqualTo []) then {
            (_pending # 0) params ["_arrival", "_laseCue"];
            private _left = ceil (_arrival - CBA_missionTime);
            private _nn   = [str _left, "00"] call fza_fnc_padString;
            _wpnStat = "HF TOF=" + _nn;
            // Locked on after launch, the cue to lase the target for 4 s from 12 s to go (fza_hellfire_fnc_tofStart)
            if (_laseCue && {_left <= 12} && {_left > 8}) then {_wpnStat = format ["LASE %1 TRGT", _nn]};
        };
        if (CBA_missionTime - (_heli getVariable ["fza_ah64_mslLaunchAt", -1e6]) < 2) then {_wpnStat = "MSL LAUNCH"};
        // An RF missile that found no target (fza_hellfire_fnc_arhSeekerUpdate)
        if (CBA_missionTime - (_heli getVariable ["fza_ah64_rfNoAcquireAt", -1e6]) < 4) then {_wpnStat = "NO ACQUIRE"};
    };
};

// The trigger pulled by this crew station holding no weapon (fza_fnc_coreControlHandle)
if (CBA_missionTime < ((_heli getVariable ["fza_ah64_trigger_" + _seat, [-1e6, -1]]) # 1)) then {_wpnStat = "WEAPON?"};

[_wpnCtl, _wpnStat]
