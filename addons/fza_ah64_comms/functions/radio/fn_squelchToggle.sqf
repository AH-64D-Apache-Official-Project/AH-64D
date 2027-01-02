/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_squelchToggle

Description:
    One of the communication panel's squelch switches: turns the radio's squelch on or off, and the switch springs back.

Parameters:
    _heli  - The helicopter
    _radio - 0 VHF, 1 UHF, 2 FM1, 3 FM2

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 0] call fza_comms_fnc_squelchToggle
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_radio"];

private _seat = [_heli] call fza_fnc_getSeat;
if (isNil "_seat") exitWith {};
[_heli, "fza_comms_squelch_" + str _radio, !([_heli, _radio] call fza_comms_fnc_squelch)] call fza_fnc_updateNetworkGlobal;
[_heli, _radio] call fza_comms_fnc_acreTune;
[_heli] call fza_comms_fnc_ufdUpdate;

private _switch = format ["%1_comm_sql_%2", _seat, ["vhf", "uhf", "fm1", "fm2"] # _radio];
_heli animateSource [_switch, 1, 0.01];
[{
    params ["_heli", "_switch"];
    _heli animateSource [_switch, 0, 0.01];
}, [_heli, _switch], COMMS_SQUELCH_SPRING] call CBA_fnc_waitAndExecute;
