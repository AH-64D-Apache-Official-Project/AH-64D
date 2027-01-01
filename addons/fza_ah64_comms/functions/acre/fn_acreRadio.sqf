/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acreRadio

Description:
    The ACRE radio in one of the aircraft's racks. ACRE builds the racks some time after a player first boards,
    so until then, and without ACRE, there is none.

Parameters:
    _heli  - The helicopter
    _radio - 0 VHF, 1 UHF, 2 FM1, 3 FM2

Returns:
    String - the radio's ID, "" when there is none

Examples:
    --- Code
    [_heli, 0] call fza_comms_fnc_acreRadio
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_radio"];

if (isNull _heli || {!(["racks"] call fza_comms_fnc_acreReady)}) exitWith {""};

// The aircraft's racks keep the radios they came with, unless a mission changes them
private _known = "fza_comms_acreId_" + str _radio;
(_heli getVariable [_known, ["", 0]]) params ["_id", "_until"];
if (diag_tickTime < _until) exitWith {_id};
private _works = {_id != "" && {(["acre_api_fnc_getRadioOnOffState", [_id], -1, [true]] call fza_comms_fnc_acreCall) isNotEqualTo -1}};
private _keep = {
    _heli setVariable [_known, [_id, diag_tickTime + ACRE_RADIO_KEPT]];
    _id
};
if (call _works) exitWith _keep;

_id = "";
call {
    if !(["acre_api_fnc_areVehicleRacksInitialized", [_heli], false] call fza_comms_fnc_acreCall) exitWith {};
    private _rack = (["acre_api_fnc_getVehicleRacks", [_heli], []] call fza_comms_fnc_acreCall) param [_radio, ""];
    if (!(_rack isEqualType "") || {_rack == ""} || {!(["acre_sys_data_fnc_isRadioInitialized", [_rack], true] call fza_comms_fnc_acreCall)}) exitWith {};
    _id = ["acre_api_fnc_getMountedRackRadio", [_rack], ""] call fza_comms_fnc_acreCall;
};
if !(call _works) exitWith {""};
call _keep
