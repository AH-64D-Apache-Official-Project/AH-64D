/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_msgHeard

Description:
    Which of an aircraft's nets a message reaches it on. It has to be friendly, powered, within reach, not heavily jammed,
    and have a radio with a net on that frequency. One flown by AI alone follows whoever calls it.

Parameters:
    _to - The helicopter receiving
    _from - The helicopter sending
    _freq - The frequency it is sent on, MHz
    _radio - The sender's radio, 0 VHF to 3 FM2

Returns:
    Number - 1 to 8, 0 when it isn't heard

Examples:
    --- Code
    [_heli, _other, 130, 0] call fza_comms_fnc_msgHeard
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_to", "_from", "_freq", "_radio"];

if (!alive _to || {!alive _from} || {_to == _from}) exitWith {COMMS_NET_NONE};
private _crew = crew _to select {alive _x};
if (_crew isEqualTo []) exitWith {COMMS_NET_NONE};
if (!(_to getVariable ["bmkhs_battBusOn", false]) && {!isEngineOn _to}) exitWith {COMMS_NET_NONE};
if ((([_to] call fza_comms_fnc_side) getFriend ([_from] call fza_comms_fnc_side)) < 0.6) exitWith {COMMS_NET_NONE};
if !([_from, _to, _radio] call fza_comms_fnc_msgReach) exitWith {COMMS_NET_NONE};

private _players = _crew select {isPlayer _x};
if (_players isEqualTo []) exitWith {1};
if (_players findIf {(_x getVariable ["fza_ah64_commsJam", 0]) >= COMMS_DATA_JAM} != -1) exitWith {COMMS_NET_NONE};

private _net = COMMS_NET_NONE;
for "_i" from 0 to COMMS_RADIO_COUNT - 1 do {
    private _tuning = ([_to, _i] call fza_comms_fnc_radio) # 0;
    if (abs ((_tuning # TUNE_FREQ) - _freq) < 0.001 && {(_tuning # TUNE_NET) != COMMS_NET_NONE}) exitWith {_net = _tuning # TUNE_NET};
};
_net
