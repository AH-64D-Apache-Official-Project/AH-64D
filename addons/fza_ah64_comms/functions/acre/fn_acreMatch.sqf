/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acreMatch

Description:
    The settings a radio needs besides the frequency to be heard on it: those of the mission's ACRE channel with
    that frequency if there is one, so any net of the ground forces works once its frequency is entered. An FM radio
    sends the tone ACRE's radios listen for, and hears those that send another or none.

Parameters:
    _frequency - MHz
    _am        - The radio is an AM one

Returns:
    Array of [ACRE channel field, value]

Examples:
    --- Code
    [59.375, false] call fza_comms_fnc_acreMatch
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
#define ACRE_TONE 250.3
params ["_frequency", "_am"];

if (_am) exitWith {[["modulation", "AM"], ["CTCSSTx", 0], ["CTCSSRx", 0], ["encryption", 0], ["optionCode", 200]]};

private _fields = [["modulation", "FM"], ["CTCSSTx", ACRE_TONE], ["CTCSSRx", 0], ["encryption", 0], ["TEK", 1], ["optionCode", 201]];
if !(["presets"] call fza_comms_fnc_acreReady) exitWith {_fields};

private _found = [_frequency] call fza_comms_fnc_acreFind;
if (_found == 0) exitWith {_fields};
private _preset = ["acre_api_fnc_getPreset", ["ACRE_PRC117F"], "default"] call fza_comms_fnc_acreCall;
private _channel = ["acre_api_fnc_getPresetChannelData", ["ACRE_PRC117F", _preset, _found - 1], [], [locationNull, createHashMap]] call fza_comms_fnc_acreCall;
_fields apply {if (_x # 0 == "CTCSSRx") then {_x} else {[_x # 0, [_channel, _x # 0, _x # 1] call fza_comms_fnc_acreField]}}
