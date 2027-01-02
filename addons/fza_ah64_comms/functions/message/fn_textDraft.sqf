/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_textDraft

Description:
    The free text this crew member is writing.

Parameters:
    _heli - The helicopter

Returns:
    Array - of four lines, "" where empty

Examples:
    --- Code
    [_heli] call fza_comms_fnc_textDraft
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli"];

private _lines = +(_heli getVariable ["fza_comms_textDraft", []]);
while {count _lines < TEXT_LINES} do {_lines pushBack ""};
_lines
