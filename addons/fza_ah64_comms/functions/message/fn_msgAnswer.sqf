/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_msgAnswer

Description:
    Answers a query by itself, on the frequency it came in on. With a player aboard only while REPLY on the RPT page is AUTO.

Parameters:
    _heli - The helicopter asked
    _from - The helicopter that asked
    _callSign - Its call sign
    _type - The query, from comms.h
    _freq - The frequency it came in on, MHz
    _sentOn - The radio it was sent on, 0 VHF to 3 FM2

Returns:
    Nothing

Examples:
    --- Code
    [_heli, _other, "GUN12", "PPQ", 130, 0] call fza_comms_fnc_msgAnswer
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_from", "_callSign", "_type", "_freq", "_sentOn"];

if (crew _heli findIf {isPlayer _x} != -1 && {!(_heli getVariable ["fza_comms_reply", true])}) exitWith {};
private _radios = [COMMS_VHF, COMMS_UHF, COMMS_FM1, COMMS_FM2] select {abs ((([_heli, _x] call fza_comms_fnc_radio) # 0 # TUNE_FREQ) - _freq) < 0.001};
// AI hears a net it isn't tuned to (fza_comms_fnc_msgHeard)
private _radio = _radios param [0, _sentOn];
private _tell = {[_heli, _this, _this select [0, 11], false] call fza_comms_fnc_advisory};
switch (_type) do {
    case MSG_PP_QUERY: {
        [_heli, MSG_PP, [getPosASL _heli], [[_from, _callSign]], _radio, true, _freq] call fza_comms_fnc_msgSend;
        "PP RESPONSE" call _tell;
    };
    case MSG_BDA_QUERY: {
        [_heli, MSG_BDA, [_heli, true] call fza_comms_fnc_shots, [[_from, _callSign]], _radio, true, _freq] call fza_comms_fnc_msgSend;
        "BDA RESPONSE" call _tell;
    };
    case MSG_FARM_QUERY: {
        [_heli, MSG_FARM, [_heli] call fza_comms_fnc_farm, [[_from, _callSign]], _radio, true, _freq] call fza_comms_fnc_msgSend;
        "FARM RESPONSE" call _tell;
    };
};
