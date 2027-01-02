/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_monitored

Description:
    Whether a crew station hears a radio: its volume knob is not fully down, or it is the one transmitted on.

Parameters:
    _heli  - The helicopter
    _radio - 0 VHF, 1 UHF, 2 FM1, 3 FM2
    _seat  - "plt" or "cpg"

Returns:
    Boolean

Examples:
    --- Code
    [_heli, 0, "plt"] call fza_comms_fnc_monitored
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_radio", "_seat"];

_radio == ([_heli, _seat] call fza_comms_fnc_rts)
    || {(_heli animationPhase format ["%1_comm_%2", _seat, ["vhf", "uhf", "fm1", "fm2"] # _radio]) > COMMS_KNOB_OFF}
