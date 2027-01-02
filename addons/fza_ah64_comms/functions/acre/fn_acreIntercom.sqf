/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acreIntercom

Description:
    The ICS switch and key. In PTT the crew member is heard on the intercom only while the key is held; ACRE has one
    other mode, voice activated, which VOX and HOT MIC both use.

Parameters:
    _what - true or false for the ICS key pressed or released, or the ICS switch's position
    _heli - The helicopter, for the switch (default: objNull)

Returns:
    Nothing

Examples:
    --- Code
    [COMMS_ICS_HOT, _heli] call fza_comms_fnc_acreIntercom
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
#define ACRE_ICS_KEY 0
#define ACRE_ICS_CREW 0
params ["_what", ["_heli", objNull]];
if !(["intercom"] call fza_comms_fnc_acreReady) exitWith {};

if (_what isEqualType true) exitWith {
    if (_what isEqualTo (missionNamespace getVariable ["fza_comms_intercomTalking", false])) exitWith {};
    fza_comms_intercomTalking = _what;
    private _key = ["acre_sys_intercom_fnc_handlePttKeyPressUp", "acre_sys_intercom_fnc_handlePttKeyPress"] select _what;
    [_key, [ACRE_ICS_KEY]] call fza_comms_fnc_acreCall;
};

// The stations are only there once ACRE has set the aircraft's intercom up
if ((_heli getVariable ["acre_sys_intercom_intercomNames", []]) isEqualTo []) exitWith {};
private _voice = ["acre_sys_intercom_fnc_getStationConfiguration", [_heli, player, ACRE_ICS_CREW, "voiceActivation"], true] call fza_comms_fnc_acreCall;
private _wanted = _what != COMMS_ICS_PTT;
if (_voice isNotEqualTo _wanted && {!(["ics", _wanted] call fza_comms_fnc_acreTried)}) then {
    ["acre_sys_intercom_fnc_setStationConfiguration", [_heli, player, ACRE_ICS_CREW, "voiceActivation", _wanted]] call fza_comms_fnc_acreCall;
};
