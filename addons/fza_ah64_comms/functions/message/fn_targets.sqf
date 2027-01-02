/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_targets

Description:
    The targets other aircraft have sent, for the TSD: until this aircraft's own radar scans (fza_fcr_fnc_armScanStart)
    or they are too old.

Parameters:
    _heli - The helicopter

Returns:
    Array of [position ASL, FCR_TYPE, whether it is moving, when it came in]

Examples:
    --- Code
    [_heli] call fza_comms_fnc_targets
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli"];

(_heli getVariable ["fza_comms_targets", []]) select {CBA_missionTime - (_x # 3) < TARGETS_TIME}
