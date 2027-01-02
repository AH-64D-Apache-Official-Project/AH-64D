/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_control

Description:
    The communication key binds, the buttons beside the up-front display and the communication panel's squelch switches.

Parameters:
    _heli - The helicopter
    _name - The key bind, without its fza_ah64_comms prefix
    _down - Pressed, or released

Returns:
    Nothing

Examples:
    --- Code
    [_heli, "Radio", true] call fza_comms_fnc_control
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_name", "_down"];

if (isNil {[_heli] call fza_fnc_getSeat}) exitWith {};
if (_name == "Radio") exitWith {[_heli, _down] call fza_comms_fnc_acreTalk};
if (_name == "Ics") exitWith {[_down] call fza_comms_fnc_acreIntercom};
if (!_down) exitWith {};

private _rts = [_heli] call fza_comms_fnc_rts;
private _idm = [_heli] call fza_comms_fnc_idm;
switch (_name) do {
    case "RtsNext": {[_heli, (_rts + 1) % COMMS_RADIO_COUNT] call fza_comms_fnc_rtsSelect};
    case "RtsPrevious": {[_heli, (_rts + COMMS_RADIO_COUNT - 1) % COMMS_RADIO_COUNT] call fza_comms_fnc_rtsSelect};
    case "IdmDown": {[_heli, (_idm + 1) % COMMS_RADIO_COUNT] call fza_comms_fnc_idmSelect};
    case "IdmUp": {[_heli, (_idm + COMMS_RADIO_COUNT - 1) % COMMS_RADIO_COUNT] call fza_comms_fnc_idmSelect};
    case "RtsVhf": {[_heli, COMMS_VHF] call fza_comms_fnc_rtsSelect};
    case "RtsUhf": {[_heli, COMMS_UHF] call fza_comms_fnc_rtsSelect};
    case "RtsFm1": {[_heli, COMMS_FM1] call fza_comms_fnc_rtsSelect};
    case "RtsFm2": {[_heli, COMMS_FM2] call fza_comms_fnc_rtsSelect};
    case "MonitorVhf": {[_heli, COMMS_VHF] call fza_comms_fnc_monitorToggle};
    case "MonitorUhf": {[_heli, COMMS_UHF] call fza_comms_fnc_monitorToggle};
    case "MonitorFm1": {[_heli, COMMS_FM1] call fza_comms_fnc_monitorToggle};
    case "MonitorFm2": {[_heli, COMMS_FM2] call fza_comms_fnc_monitorToggle};
    case "SquelchVhf": {[_heli, COMMS_VHF] call fza_comms_fnc_squelchToggle};
    case "SquelchUhf": {[_heli, COMMS_UHF] call fza_comms_fnc_squelchToggle};
    case "SquelchFm1": {[_heli, COMMS_FM1] call fza_comms_fnc_squelchToggle};
    case "SquelchFm2": {[_heli, COMMS_FM2] call fza_comms_fnc_squelchToggle};
    case "Last": {[_heli, _rts] call fza_comms_fnc_last};
    case "Guard": {[_heli, COMMS_UHF] call fza_comms_fnc_guard};
};
