/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_volume

Description:
    How loud a crew station has a radio, from its communication panel. MASTER turns everything down.

Parameters:
    _heli  - The helicopter
    _radio - 0 VHF, 1 UHF, 2 FM1, 3 FM2
    _seat  - "plt" or "cpg"

Returns:
    Number - 0 to 1

Examples:
    --- Code
    [_heli, 0, "plt"] call fza_comms_fnc_volume
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_radio", "_seat"];

private _knob = _heli animationPhase format ["%1_comm_%2", _seat, ["vhf", "uhf", "fm1", "fm2"] # _radio];
((_knob * (_heli animationPhase (_seat + "_comm_master")) / COMMS_MASTER_NORMAL) max 0) min 1
