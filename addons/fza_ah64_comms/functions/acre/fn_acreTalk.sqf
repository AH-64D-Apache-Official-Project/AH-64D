/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acreTalk

Description:
    Starts or stops transmitting with ACRE on the selected radio.

    Only a transmission this started is stopped again, so ACRE's own push to talk keys are not cut off.

Parameters:
    _heli - The helicopter
    _down - Start, or stop

Returns:
    Nothing

Examples:
    --- Code
    [_heli, true] call fza_comms_fnc_acreTalk
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_down"];
if !(["talk"] call fza_comms_fnc_acreReady) exitWith {};

if (!_down) exitWith {
    if !(missionNamespace getVariable ["fza_comms_talking", false]) exitWith {};
    fza_comms_talking = false;
    ["acre_sys_core_fnc_handleMultiPttKeyPressUp", [-1]] call fza_comms_fnc_acreCall;
};

if (ACRE_KEY_HELD) exitWith {};
private _id = [_heli, [_heli] call fza_comms_fnc_rts] call fza_comms_fnc_acreRadio;
if (_id == "") exitWith {};
["acre_api_fnc_setCurrentRadio", [_id]] call fza_comms_fnc_acreCall;
if ((["acre_api_fnc_getCurrentRadio", [], ""] call fza_comms_fnc_acreCall) != _id) exitWith {};
fza_comms_talking = true;
["acre_sys_core_fnc_handleMultiPttKeyPress", [-1]] call fza_comms_fnc_acreCall;
