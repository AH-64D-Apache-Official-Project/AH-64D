/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_chatChannel

Description:
    Without ACRE, the radio transmitted on and the game's own chat channel follow each other: VHF is global, UHF side,
    FM1 command and FM2 group.

Parameters:
    _heli   - The helicopter
    _select - The crew member has just selected a radio, so the channel is set (default: false)

Returns:
    Nothing

Examples:
    --- Code
    [_heli, true] call fza_comms_fnc_chatChannel
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", ["_select", false]];
if (isClass (configFile >> "CfgPatches" >> "acre_main")) exitWith {};

private _seat = [_heli] call fza_fnc_getSeat;
if (isNil "_seat") exitWith {};
if (_select) then {setCurrentChannel ([_heli, _seat] call fza_comms_fnc_rts)};

private _channel = currentChannel;
private _before = missionNamespace getVariable ["fza_comms_channel", _channel];
fza_comms_channel = _channel;
if (!_select && {_channel != _before} && {_channel in [COMMS_VHF, COMMS_UHF, COMMS_FM1, COMMS_FM2]}) then {
    [_heli, "fza_comms_rts_" + _seat, _channel] call fza_fnc_updateNetworkGlobal;
};
