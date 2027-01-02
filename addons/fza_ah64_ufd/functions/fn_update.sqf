/* ----------------------------------------------------------------------------
Function: fza_ufd_fnc_update

Description:
    handles the ufd textures

Parameters:

Returns:
    Nothing

Examples:
    [_heli] spawn fza_fnc_Ufd;

Author:
    Unknown
---------------------------------------------------------------------------- */
params ["_heli"];
#include "\fza_ah64_mpd\headers\mfdConstants.h"
#include "\fza_ah64_controls\headers\wcaConstants.h"

#define UFD_BOOT_UNSEEN -2
#define UFD_BOOT_OFF -1
#define UFD_BOOT_FLASH 0.4375
// Three flashes, then held steady
#define UFD_BOOT_STEADY (6 * UFD_BOOT_FLASH)
#define UFD_BOOT_HOLD (UFD_BOOT_STEADY + 2.1)
#define UFD_BOOT_ROW_STEP 0.2625
#define UFD_ROWS 10

if (!(isNil "fza_ah64_noufd")) exitWith {};
if (cba_missiontime <= 0) exitWith {};
if (!(_heli getVariable ["fza_ah64_aircraftInitialised", false]) || ((driver _heli != player && gunner _heli != player)) || !(_heli isKindOf "fza_ah64base")) exitWith {};

// Per-frame: clear this seat's CHECK-active var when not on the fuel page
// (draw sets it to true when CHECK sub-format is open; this clears it on nav away)
private _checkSeatVar = ["bmkhs_checkActiveCpg", "bmkhs_checkActivePlt"] select (player == driver _heli);
private _fuelOpen = ("fuel" in ([_heli, 0] call fza_mpd_fnc_currentPage)) || ("fuel" in ([_heli, 1] call fza_mpd_fnc_currentPage));
if (!_fuelOpen) then { [_heli, _checkSeatVar, false] call fza_fnc_updateNetworkGlobal; };

///end gunner weapon damage//
private _battBusOn = _heli getVariable "bmkhs_battBusOn";
private _dcBusOn   = _heli getVariable "bmkhs_dcBusOn";

///EWCA//
//pilot
if (_battBusOn || _dcBusOn) then {
    // Power already on when first seen (hot start, joining a crew) skips the boot
    private _bootTime = _heli getVariable ["fza_ufd_bootTime", UFD_BOOT_UNSEEN];
    if (_bootTime == UFD_BOOT_UNSEEN || _bootTime == UFD_BOOT_OFF) then {
        _bootTime = [cba_missiontime, -1e6] select (_bootTime == UFD_BOOT_UNSEEN);
        _heli setVariable ["fza_ufd_bootTime", _bootTime];
    };
    private _bootElapsed = cba_missiontime - _bootTime;
    private _bootRows = 0 max ceil ((_bootElapsed - UFD_BOOT_HOLD) / UFD_BOOT_ROW_STEP) min UFD_ROWS;
    _heli setUserMFDValue [MFD_IND_BATT, [1, 2] select (_bootRows >= UFD_ROWS)];
    private _allWcas = [_heli] call fza_fnc_coreGetWCAs;
    private _wcas = _allWcas select {_x # 2 != ""}; //Removes any WCAs that shouldn't be shown on the EUFD
    private _warnings = (_wcas select {_x # 0 == WCA_WARNING}) apply {_x # 2};
    private _cautions = (_wcas select {_x # 0 == WCA_CAUTION}) apply {_x # 2};
    private _advisories = (_wcas select {_x # 0 == WCA_ADVISORY}) apply {_x # 2};

    private _blankWarning  = "         ";     //9
    private _blankCaution  = "             "; //13
    private _blankAdvisory = "           ";   //11

    //Engine Autopage
    private _mpdLeft  = [_heli, 0] call fza_mpd_fnc_currentPage;
    private _mpdright = [_heli, 1] call fza_mpd_fnc_currentPage;
    private _autoPageCheck = _heli getVariable ["fza_ah64_engineAutoPageCheck", []];
    //The fire warnings have no UFD text, but still autopage
    private _autoPageList = (_allWcas select {_x # 0 != WCA_ADVISORY}) apply {_x # 1};
    private _autoPageEngine = false;
    {if !(_x in _autoPageCheck) then {_autoPageEngine = true;};} forEach _autoPageList;
    _heli setVariable ["fza_ah64_engineAutoPageCheck", _autoPageList];

    if _autoPageEngine then {
        if (_mpdLeft == "eng" || _mpdRight == "eng") exitWith {};
        if (_mpdLeft == "flt") exitWith {
            [_heli, 1, "eng"] call fza_mpd_fnc_setCurrentPage;
        };
        [_heli, 0, "eng"] call fza_mpd_fnc_setCurrentPage;
    };

    for "_i" from 0 to 5 do {
        _heli setUserMFDText [MFD_TEXT_IND_UFDTEXT0 + _i, format["%1|%2|%3",
            if (count _warnings > _i) then {[_warnings # _i, _blankWarning, true] call fza_fnc_padString} else {_blankWarning},
            if (count _cautions > _i) then {[_cautions # _i, _blankCaution, true] call fza_fnc_padString} else {_blankCaution},
            if (count _advisories > _i) then {[_advisories # _i, _blankAdvisory, true] call fza_fnc_padString} else {_blankAdvisory}
        ]];
    };

    {
        _x params ["_text", "_marks"];
        _heli setUserMFDText [MFD_TEXT_IND_UFDTEXT0 + 5 + _forEachIndex, _text];
        _heli setUserMFDValue [MFD_IND_UFD_RADIO + _forEachIndex, [0, _marks] select (_bootRows >= 6 + _forEachIndex)];
    } forEach (_heli getVariable ["fza_comms_ufd", []]);
    // A radio's row once it has loaded
    (_heli getVariable ["fza_comms_ufdIdm", [-1, -1]]) apply {[0, _x + 1] select (_bootRows >= 6 + _x)} params ["_ownIdm", "_otherIdm"];
    _heli setUserMFDValue [MFD_IND_UFD_IDM, 5 * _ownIdm + _otherIdm];

    private _pylonMagazines  = getPylonMagazines _heli;
    private _numExtTanks     = 0;
    if (["auxTank", _pylonMagazines select 0] call BIS_fnc_inString) then {
        _numExtTanks  = _numExtTanks + 1;
    };
    if (["auxTank", _pylonMagazines select 4] call BIS_fnc_inString) then {
        _numExtTanks  = _numExtTanks + 1;
    };
    if (["auxTank", _pylonMagazines select 8] call BIS_fnc_inString) then {
        _numExtTanks  = _numExtTanks + 1;
    };
    if (["auxTank", _pylonMagazines select 12] call BIS_fnc_inString) then {
        _numExtTanks  = _numExtTanks + 1;
    };

    if (_heli getVariable ["bmkhs_ctrTankInstalled", false]) then {
        _heli setUserMFDValue [MFD_IND_IAFS_INSTALLED, _numExtTanks];
    } else {
        _heli setUserMFDValue [MFD_IND_IAFS_INSTALLED, (_numExtTanks + 5)];
    };

    private _ufdTotalFuelLbs = (
          (_heli getVariable ["bmkhs_fwdTankMass", 0])
        + (_heli getVariable ["bmkhs_aftTankMass", 0])
        + (_heli getVariable ["bmkhs_ctrTankMass", 0])
        + (_heli getVariable ["bmkhs_stn1TankMass", 0])
        + (_heli getVariable ["bmkhs_stn2TankMass", 0])
        + (_heli getVariable ["bmkhs_stn3TankMass", 0])
        + (_heli getVariable ["bmkhs_stn4TankMass", 0])
    ) * 2.20462;
    _heli setUserMFDText [MFD_TEXT_IND_UFD_FUEL, str (round (_ufdTotalFuelLbs / 10) * 10)];

    if (_bootRows < UFD_ROWS) then {
        for "_i" from _bootRows to (UFD_ROWS - 2) do {
            _heli setUserMFDText [MFD_TEXT_IND_UFDTEXT0 + _i, ""];
        };
        if (_bootRows == 0 && {_bootElapsed >= UFD_BOOT_STEADY || {floor (_bootElapsed / UFD_BOOT_FLASH) mod 2 == 0}}) then {
            _heli setUserMFDText [MFD_TEXT_IND_UFDTEXT0 + 5, "     NO COMMUNICATIONS WITH SP"];
        };
    };
} else {
    _heli setUserMFDValue [MFD_IND_BATT, 0];
    _heli setVariable ["fza_ufd_bootTime", UFD_BOOT_OFF];
};
