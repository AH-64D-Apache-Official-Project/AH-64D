/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_monitorToggle

Description:
    Turns a radio's volume knob in the player's crew station fully down, so it is no longer heard, or back to where
    it was.

Parameters:
    _heli  - The helicopter
    _radio - 0 VHF, 1 UHF, 2 FM1, 3 FM2

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 1] call fza_comms_fnc_monitorToggle
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_radio"];

private _seat = [_heli] call fza_fnc_getSeat;
if (isNil "_seat") exitWith {};
private _knob = format ["%1_comm_%2", _seat, ["vhf", "uhf", "fm1", "fm2"] # _radio];
private _before = "fza_comms_before_" + _knob;
private _now = _heli animationPhase _knob;
if (_now > COMMS_KNOB_OFF) exitWith {
    _heli setVariable [_before, _now];
    _heli animateSource [_knob, 0];
};
_heli animateSource [_knob, _heli getVariable [_before, COMMS_KNOB_START]];
