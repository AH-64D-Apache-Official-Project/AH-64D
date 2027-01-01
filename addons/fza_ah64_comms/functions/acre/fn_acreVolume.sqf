/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acreVolume

Description:
    How loud this player hears an ACRE radio. ACRE shares a radio's volume with everyone, so this sets it on this
    machine alone, and each crew station has its own.

Parameters:
    _id     - The ACRE radio's ID
    _volume - 0 to 1

Returns:
    Nothing

Examples:
    --- Code
    ["ACRE_PRC117F_ID_1", 0.5] call fza_comms_fnc_acreVolume
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_id", "_volume"];
if !(["volume"] call fza_comms_fnc_acreReady) exitWith {};

private _now = ["acre_sys_data_fnc_dataEvent", [_id, "getState", "volume"], -1] call fza_comms_fnc_acreCall;
if (abs (_now - _volume) < 0.005 || {["volume" + _id, _volume] call fza_comms_fnc_acreTried}) exitWith {};
["acre_sys_data_fnc_processRadioEvent", ["CfgAcreDataInterface", _id, "setVolume", _volume, true]] call fza_comms_fnc_acreCall;
if !(isNil "acre_sys_core_speaking_cache_valid") then {acre_sys_core_speaking_cache_valid = false};
