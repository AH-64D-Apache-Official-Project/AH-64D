/* ----------------------------------------------------------------------------
Function: fza_weapons_fnc_init

Description:
    Initialize public variables on mission startup
    To set up information accessible by all crew members

Parameters:
    _heli - the helicopter upon which to execute the code

Returns:
    Nothing

Examples:
    [_heli] call fza_weapons_fnc_init

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli"];

[_heli] call fza_fnc_weaponTriggerAction;

if (!(_heli getVariable ["fza_ah64_weaponsInitialised", false]) && local _heli) then {
    _heli setVariable ["fza_ah64_weaponsInitialised", true, true];

    _heli selectWeaponTurret ["fza_ma_safe", [0], "fza_ma_safe"];

    // Each weapon's [inhibit, block] from its driver, each crew station's own line of sight inhibit (fza_fnc_weaponAim)
    {_heli setVariable ["fza_ah64_weaponInhibit_" + _x, ["", 0], true]} forEach ["gun", "rkt", "msl"];
    {_heli setVariable ["fza_ah64_sightInhibit_" + _x, "", true]} forEach ["plt", "cpg"];
    // RF missile power (fza_hellfire_fnc_rfPowerUpdate): the MSL PWR selection, the powered missiles [slot, ready time]
    _heli setVariable ["fza_ah64_mslPwr", MSL_PWR_AUTO, true];
    _heli setVariable ["fza_ah64_rfPower", [], true];
    // Each crew station's missile MODE, and the missile advanced to in MAN (fza_fnc_weaponMissileAdvance)
    _heli setVariable ["fza_ah64_mslMode_plt", MSL_MODE_NORM, true];
    _heli setVariable ["fza_ah64_mslMode_cpg", MSL_MODE_NORM, true];
    _heli setVariable ["fza_ah64_mslSlot", -1, true];
    _heli setVariable ["fza_ah64_rocketsalvo",      2, true];
    _heli setVariable ["fza_ah64_rocketPylonElev",  0, true];
    _heli setVariable ["fza_ah64_rocketSteerAz",    0, true];
    _heli setVariable ["fza_ah64_rocketSolutionTof", 0, true];
    _heli setVariable ["fza_ah64_rocketFuze", ["", 0, 0], true];

    private _rockets = weapons _heli select {_x isKindOf ["fza_hydra70", configFile >> "CfgWeapons"]};
    _heli setVariable ["fza_ah64_selectedRocket", ["", _rockets # 0] select (_rockets isNotEqualTo []), true];
    private _missiles = weapons _heli select {_x isKindOf ["fza_hellfire", configFile >> "CfgWeapons"]};
    _heli setVariable ["fza_ah64_selectedMissile", ["", _missiles # 0] select (_missiles isNotEqualTo []), true];
    // Each crew station's WAS record (fza_fnc_weaponActionSwitch); the weapons each holds are worked out from them on
    // every machine (fza_fnc_wasState)
    _heli setVariable ["fza_ah64_wasRec_plt", [WAS_WEAPON_NONE, 0, objNull], true];
    _heli setVariable ["fza_ah64_wasRec_cpg", [WAS_WEAPON_NONE, 0, objNull], true];
};

// In Eden the pylons are kept on the gunner's turret in the mission itself
if (is3DEN) exitWith {
    if !(_heli getVariable ["fza_weapons_edenHandler", false]) then {
        _heli setVariable ["fza_weapons_edenHandler", true];
        _heli addEventHandler ["AttributesChanged3DEN", {[_this # 0] call fza_weapons_fnc_edenPylonTurrets}];
    };
};

// Pylons set to the pilot in Eden, moved while one machine still has the aircraft and the CPG's turret
[_heli] call fza_fnc_weaponPylonCheckValid;

// Any pylon change made on this machine (Zeus Enhanced, ACE, a script) is checked the frame after, once a frame. Other
// machines' changes, and their syncs here, also fire it; the check only acts where the aircraft is local.
if !(_heli getVariable ["fza_weapons_pylonChangedHandler", false]) then {
    _heli setVariable ["fza_weapons_pylonChangedHandler", true];
    // An engine event HEMTT 1.23 doesn't list
    private _event = "PylonChanged";
    _heli addEventHandler [_event, {
        params ["_heli"];
        if (!local _heli || {_heli getVariable ["fza_weapons_pylonCheckDue", false]}) exitWith {};
        _heli setVariable ["fza_weapons_pylonCheckDue", true];
        [{
            _this setVariable ["fza_weapons_pylonCheckDue", false];
            [_this] call fza_fnc_weaponPylonCheckValid;
        }, _heli] call CBA_fnc_execNextFrame;
    }];
    _heli addEventHandler ["Local", {
        params ["_heli", "_isLocal"];
        if (_isLocal) then {_heli setVariable ["fza_weapons_localSince", diag_tickTime]};
    }];
};
