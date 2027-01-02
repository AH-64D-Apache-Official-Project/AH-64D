/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acreVolume

Description:
    How loud this player hears an ACRE radio. ACRE shares a radio's volume with everyone, so this sets it on this
    machine alone, and each crew station has its own. If that can't be done it is set as ACRE does, by one of the crew
    for both.

Parameters:
    _id     - The ACRE radio's ID
    _volume - 0 to 1
    _shares - This player is the one who sets it when it is the same for both

Returns:
    Nothing

Examples:
    --- Code
    ["ACRE_PRC117F_ID_1", 0.5, true] call fza_comms_fnc_acreVolume
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_id", "_volume", "_shares"];

private _now = -1;
if (["volume"] call fza_comms_fnc_acreReady) then {
    _now = ["acre_sys_data_fnc_dataEvent", [_id, "getState", "volume"], -1] call fza_comms_fnc_acreCall;
};
private _alone = _now >= 0;
if (!_alone) then {
    if (_shares) then {_now = ["acre_api_fnc_getRadioVolume", [_id], -1] call fza_comms_fnc_acreCall} else {_now = _volume};
};
if (abs (_now - _volume) < 0.005 || {["volume" + _id, _volume] call fza_comms_fnc_acreTried}) exitWith {};
if (!_alone) exitWith {["acre_api_fnc_setRadioVolume", [_id, _volume], false] call fza_comms_fnc_acreCall};
["acre_sys_data_fnc_processRadioEvent", ["CfgAcreDataInterface", _id, "setVolume", _volume, true]] call fza_comms_fnc_acreCall;
if !(isNil "acre_sys_core_speaking_cache_valid") then {acre_sys_core_speaking_cache_valid = false};
