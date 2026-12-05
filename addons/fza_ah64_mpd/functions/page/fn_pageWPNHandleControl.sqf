#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli", "_mpdIndex", "_control", "_state"];

// The rocket quantity list covers ACQ at R6 (pages\wpn\rkt.hpp), so R6 is its 24 while it is open
private _acqShown = (_state get "selectedWeapon") != WAS_WEAPON_RKT || {(_state getOrDefault ["popOutMenu", 0]) == 0};
if ([_heli, _mpdIndex, _control, _acqShown] call fza_mpd_fnc_acqHandleControl) exitWith {};

private _selectedWeapon = _state get "selectedWeapon";

switch (_selectedWeapon) do {
    case WAS_WEAPON_GUN: {
        _this call fza_mpd_fnc_WpnGunHandleControl;
    };
    case WAS_WEAPON_RKT: {
        _this call fza_mpd_fnc_WpnRktHandleControl;
    };
    case WAS_WEAPON_MSL: {
        _this call fza_mpd_fnc_WpnMslHandleControl;
    };
};

switch (_control) do {
    case "t1": {
        [_heli, _mpdIndex, "chan"] call fza_mpd_fnc_setCurrentPage;
    };
    case "t2": {
        [_heli, _mpdIndex, "ase"] call fza_mpd_fnc_setCurrentPage;
    };
    case "t4": {
        [_heli, _mpdIndex, "code"] call fza_mpd_fnc_setCurrentPage;
    };
    case "r5": {
        if (isNull laserTarget _heli) then {
            [_heli] spawn fza_fnc_laserArm;
        } else {
            [_heli] spawn fza_fnc_laserDisarm;
        };
    };
    case "b2": {
        //Select M230
        if (_heli getVariable "fza_ah64_was" == WAS_WEAPON_NONE) then {
            if (_state get "selectedWeapon" != WAS_WEAPON_GUN) then {
                _state set ["selectedWeapon", WAS_WEAPON_GUN];
                _state set ["variant", 0];
            } else {
                _state set ["selectedWeapon", WAS_WEAPON_NONE];
                _state set ["variant", 0];
            }
        };
    };
    case "b3": {
        //Select Missile
        if (_heli getVariable "fza_ah64_was" == WAS_WEAPON_NONE) then {
            if (_state get "selectedWeapon" != WAS_WEAPON_MSL) then {
                _state set ["selectedWeapon", WAS_WEAPON_MSL];
                _state set ["variant", 0];
            } else {
                _state set ["selectedWeapon", WAS_WEAPON_NONE];
                _state set ["variant", 0];
            }
        };
    };
    case "b5": {
        if (_heli getVariable "fza_ah64_was" == WAS_WEAPON_NONE) then {
            if (_state get "selectedWeapon" != WAS_WEAPON_RKT) then {
                _state set ["selectedWeapon", WAS_WEAPON_RKT];
                _state set ["variant", 0];
            } else {
                _state set ["selectedWeapon", WAS_WEAPON_NONE];
                _state set ["variant", 0];
            }
        };
    };
    case "b1": {
        [_heli, _mpdIndex, "menu"] call fza_mpd_fnc_setCurrentPage;
    };
    case "b6": {
        // MANRNG: a range in metres selects manual range, A selects auto range
        private _checker = {
            params ["_input", "", "_heli"];
            if (toUpper _input == "A") exitWith {[true, -1]};
            if !(_input regexMatch "^\d+$") exitWith {false};
            private _range = parseNumber _input;
            if (_range < RANGE_MANUAL_MIN || _range > RANGE_MANUAL_MAX) exitWith {false};
            [true, _range]
        };
        private _callback = {
            params ["_range", "", "_heli"];
            if (_range < 0) then {
                [_heli, player, RANGE_SRC_AUTO] call fza_fnc_targetingRangeSet;
            } else {
                [_heli, player, RANGE_SRC_MANUAL, _range] call fza_fnc_targetingRangeSet;
            };
            [] call fza_ku_fnc_stopInput;
        };
        [_heli, "RANGE", _callback, _checker, _state, ""] call fza_ku_fnc_addPrompt;
    };
    case "t5": {
        [_heli, _mpdIndex, "coord"] call fza_mpd_fnc_setCurrentPage;
    };
};
