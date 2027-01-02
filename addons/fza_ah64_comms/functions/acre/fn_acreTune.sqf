/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acreTune

Description:
    Sets one of the aircraft's ACRE radios to what the aircraft has it tuned to, for every player.

    The frequency and squelch are laid over the radio's first channel, so only a few values are sent. A channel picked in
    ACRE's own radio window is set back, as the aircraft's controls are what tune it.

Parameters:
    _heli  - The helicopter
    _radio - 0 VHF, 1 UHF, 2 FM1, 3 FM2

Returns:
    Boolean - the radio is on its frequency

Examples:
    --- Code
    [_heli, 0] call fza_comms_fnc_acreTune
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_radio"];

private _id = [_heli, _radio] call fza_comms_fnc_acreRadio;
if (_id == "") exitWith {false};

private _am = _radio in [COMMS_VHF, COMMS_UHF];
private _frequency = ([_heli, _radio] call fza_comms_fnc_radio) # 0 # TUNE_FREQ;
private _power = [_heli, _radio] call fza_comms_fnc_power;
private _squelch = [COMMS_SQUELCH_OFF, COMMS_SQUELCH_ON] select ([_heli, _radio] call fza_comms_fnc_squelch);

private _now = [];
if (["tune"] call fza_comms_fnc_acreReady) then {
    _now = ["acre_sys_data_fnc_dataEvent", [_id, "getCurrentChannelData"], [], [locationNull, createHashMap]] call fza_comms_fnc_acreCall;
};
if (_now isEqualType []) exitWith {[_id, _frequency] call fza_comms_fnc_acreChannel};
private _laid = ["acre_sys_data_fnc_dataEvent", [_id, "getState", "optChannelData"], [], [locationNull, createHashMap]] call fza_comms_fnc_acreCall;
if (abs (([_now, "frequencyTX", -1] call fza_comms_fnc_acreField) - _frequency) < COMMS_STEP / 10
    && {abs (([_now, "power", -1] call fza_comms_fnc_acreField) - _power) < 1}
    && {([_now, "modulation", ""] call fza_comms_fnc_acreField) == (["FM", "AM"] select _am)}
    && {([_now, "CTCSSRx", 0] call fza_comms_fnc_acreField) == 0}
    && {([_laid, "squelch", _squelch] call fza_comms_fnc_acreField) == _squelch}) exitWith {true};
if (["tune" + _id, [_frequency, _power, _squelch]] call fza_comms_fnc_acreTried) exitWith {false};

// Of the kind ACRE keeps its channels in, made here if ACRE can't be asked for one
private _overlay = if (_now isEqualType createHashMap) then {createHashMap} else {
    private _hash = ["acre_main_fnc_fastHashCreate", [], [], [locationNull]] call fza_comms_fnc_acreCall;
    if (_hash isEqualType []) then {createLocation [type _now, [-1000, -1000, 0], 0, 0]} else {_hash}
};
if (_overlay isEqualTo locationNull) exitWith {false};
{
    if (_overlay isEqualType createHashMap) then {_overlay set _x} else {_overlay setVariable _x};
} forEach ([["frequencyTX", _frequency], ["frequencyRX", _frequency], ["power", _power], ["squelch", _squelch], ["name", COMMS_RADIO_NAMES # _radio]] + ([_frequency, _am] call fza_comms_fnc_acreMatch));

// Without this ACRE waits five seconds before telling the other players
["acre_sys_data_fnc_addHighPriorityId", [_id]] call fza_comms_fnc_acreCall;
{
    ["acre_sys_data_fnc_dataEvent", [_id, "setState", _x]] call fza_comms_fnc_acreCall;
} forEach [["pgm_pa_mode", "BYPASS"], ["optChannelId", 0], ["optChannelData", _overlay]];
if ((["acre_sys_data_fnc_dataEvent", [_id, "getCurrentChannel"], 0] call fza_comms_fnc_acreCall) != 0) then {
    ["acre_sys_data_fnc_dataEvent", [_id, "setCurrentChannel", 0]] call fza_comms_fnc_acreCall;
};
["acre_sys_data_fnc_removeHighPriorityId", [_id]] call fza_comms_fnc_acreCall;
true
