/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acreFind

Description:
    Which of the ground forces' ACRE channels has a frequency.

Parameters:
    _frequency - MHz

Returns:
    Number - 1 to 100, 0 when none has it

Examples:
    --- Code
    [59.375] call fza_comms_fnc_acreFind
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_frequency"];

private _found = 0;
for "_channel" from 1 to ACRE_CHANNELS do {
    if (abs (([_channel] call fza_comms_fnc_acrePreset) - _frequency) < COMMS_STEP / 10) exitWith {_found = _channel};
};
_found
