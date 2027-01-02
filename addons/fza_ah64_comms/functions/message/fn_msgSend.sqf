/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_msgSend

Description:
    Sends data to other aircraft on one of the radios. Those that don't acknowledge it are tried again as often as the net
    is set to, and then the crew is told (fza_comms_fnc_msgUpdate).

Parameters:
    _heli - The helicopter
    _type - The type, from comms.h
    _data - What is sent
    _members - Array of [helicopter, call sign] to send it to, the helicopter null when it isn't in the mission
    _radio - The radio to send it on, 0 VHF to 3 FM2
    _reply - It answers a query, default false
    _freq - The frequency to send it on, MHz, default the one the radio is tuned to

Returns:
    Nothing

Examples:
    --- Code
    [_heli, "PP", [getPosASL _heli], [[_other, "GUN12"]], 0] call fza_comms_fnc_msgSend
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_type", "_data", "_members", "_radio", ["_reply", false], ["_freq", -1]];

if (_members isEqualTo [] || {!alive _heli}) exitWith {};

fza_comms_msgCount = (missionNamespace getVariable ["fza_comms_msgCount", 0]) + 1;
private _id = format ["%1_%2", clientOwner, fza_comms_msgCount];
private _tuning = ([_heli, _radio] call fza_comms_fnc_radio) # 0;
if (_freq < 0) then {_freq = _tuning # TUNE_FREQ};
private _callSign = ([_heli] call fza_comms_fnc_member) # MEMBER_CALLSIGN;
private _message = [_id, _type, _heli, _callSign, _freq, _radio, _data, clientOwner, _reply];
private _retries = ([_heli, _tuning # TUNE_NET] call fza_comms_fnc_netModem) # 1;

// Before it is sent, as an aircraft on this machine acknowledges at once
fza_comms_pending pushBack [_id, _heli, _radio, _message, +_members, _retries, diag_tickTime + MSG_ACK_WAIT];
{
    _x params ["_to"];
    if (!isNull _to) then {["fza_comms_msg", [_to, _message], _to] call CBA_fnc_targetEvent};
} forEach _members;
