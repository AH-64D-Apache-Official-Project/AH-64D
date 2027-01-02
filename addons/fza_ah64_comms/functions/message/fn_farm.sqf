/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_farm

Description:
    An aircraft's fuel, ammunition, rockets and missiles, for a report.

Parameters:
    _heli - The helicopter

Returns:
    Array - [call sign, time, position, fuel in pounds, gun rounds, rockets, RF missiles, SAL1, SAL2, other missiles, chaff, flares],
    -1 for what it has nothing to carry on

Examples:
    --- Code
    [_heli] call fza_comms_fnc_farm
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
#define KG_TO_LB 2.20462
params ["_heli"];

private _fuel = 0;
if (crew _heli findIf {isPlayer _x} != -1) then {
    {_fuel = _fuel + (_heli getVariable ["bmkhs_" + _x + "TankMass", 0])} forEach ["fwd", "aft", "ctr", "stn1", "stn2", "stn3", "stn4"];
} else {
    _fuel = (fuel _heli) * (_heli getVariable ["bmkhs_maxTotFuelMass", 0]);
};

private _rockets  = -1;
private _missiles = -1;
private _rf = 0;
private _sal1 = 0;
private _sal2 = 0;
{
    if (_x == "") then {continue};
    private _config = configFile >> "CfgMagazines" >> _x;
    private _kind = getText (_config >> "fza_pylonType");
    private _count = (_heli ammoOnPylon (_forEachIndex + 1)) max 0;
    if (_kind == "rocket") then {_rockets = (_rockets max 0) + _count};
    if (_kind != "hellfire") then {continue};
    _missiles = (_missiles max 0) + _count;
    switch (toLowerANSI getText (_config >> "ammo")) do {
        case "fza_agm114l": {_rf = _rf + _count};
        case "fza_agm114fa": {_sal1 = _sal1 + _count};
        case "fza_agm114k";
        case "fza_agm114k2a";
        case "fza_agm114n": {_sal2 = _sal2 + _count};
    };
} forEach getPylonMagazines _heli;
private _none = _missiles < 0;
([_heli] call fza_ase_fnc_cmCounts) params ["_flareL", "_flareR", "_chaff"];

[
    ([_heli] call fza_comms_fnc_member) # MEMBER_CALLSIGN,
    [dayTime, "HH:MM:SS"] call BIS_fnc_timeToString,
    getPosASL _heli,
    round (_fuel * KG_TO_LB / 10) * 10,
    _heli ammo "fza_m230",
    _rockets,
    [_rf, -1] select _none,
    [_sal1, -1] select _none,
    [_sal2, -1] select _none,
    [_missiles - _rf - _sal1 - _sal2, -1] select _none,
    _chaff,
    _flareL + _flareR
]
