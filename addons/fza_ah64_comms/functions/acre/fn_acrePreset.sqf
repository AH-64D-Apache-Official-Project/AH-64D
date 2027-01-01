/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acrePreset

Description:
    The frequency the ground forces' radios have for one of their ACRE channels.

Parameters:
    _channel - 1 to 100

Returns:
    Number - MHz, 0 without ACRE or when there is no such channel

Examples:
    --- Code
    [1] call fza_comms_fnc_acrePreset
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#define ACRE_PRESETS_KEPT 10
params ["_channel"];
if !(["presets"] call fza_comms_fnc_acreReady) exitWith {0};

// Looked up on every draw of the COM page, and missions only change them as they start
if (isNil "fza_comms_acrePresets" || {diag_tickTime > fza_comms_acrePresetsUntil}) then {
    fza_comms_acrePresets = createHashMap;
    fza_comms_acrePresetsUntil = diag_tickTime + ACRE_PRESETS_KEPT;
};
if (_channel in fza_comms_acrePresets) exitWith {fza_comms_acrePresets get _channel};

private _preset = ["acre_api_fnc_getPreset", ["ACRE_PRC117F"], "default"] call fza_comms_fnc_acreCall;
private _data = ["acre_api_fnc_getPresetChannelData", ["ACRE_PRC117F", _preset, _channel - 1], [], [locationNull, createHashMap]] call fza_comms_fnc_acreCall;
private _frequency = ([_data, "frequencyTX", 0] call fza_comms_fnc_acreField) max 0;
fza_comms_acrePresets set [_channel, _frequency];
_frequency
