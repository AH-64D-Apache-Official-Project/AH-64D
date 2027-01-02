/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_mpdNotice

Description:
    Shows a line at the foot of a COM or NET page for a few seconds.

Parameters:
    _state  - The page's state
    _notice - The text

Returns:
    Nothing

Examples:
    --- Code
    [_state, "NET FULL"] call fza_comms_fnc_mpdNotice
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_state", "_notice"];

_state set ["notice", [_notice, diag_tickTime + COMMS_NOTICE_TIME]];
_state set ["nextDraw", 0];
