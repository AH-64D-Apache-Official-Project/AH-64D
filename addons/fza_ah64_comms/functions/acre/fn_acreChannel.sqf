/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acreChannel

Description:
    Tunes an ACRE radio when its frequency can't be set (fza_comms_fnc_acreTune), with what ACRE has for other mods to
    use: by putting it on the ACRE channel that has the frequency. Only a frequency on one of those channels can be
    had like this.

Parameters:
    _id        - The ACRE radio's ID
    _frequency - MHz

Returns:
    Boolean - the radio is on its frequency

Examples:
    --- Code
    ["ACRE_PRC117F_ID_1", 59.375] call fza_comms_fnc_acreChannel
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_id", "_frequency"];

private _channel = [_frequency] call fza_comms_fnc_acreFind;
if (_channel == 0) exitWith {false};
if ((["acre_api_fnc_getRadioChannel", [_id], -1] call fza_comms_fnc_acreCall) == _channel) exitWith {true};
if !(["channel" + _id, _channel] call fza_comms_fnc_acreTried) then {
    ["acre_api_fnc_setRadioChannel", [_id, _channel], false] call fza_comms_fnc_acreCall;
};
false
