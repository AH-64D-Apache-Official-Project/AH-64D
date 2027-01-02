/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_mpdCell

Description:
    The cell of a COM or NET page beside an MPD button.

Parameters:
    _control - The button, "l1" to "l6" or "r1" to "r6"

Returns:
    Number - 1 to 6 on the left, 7 to 12 on the right, 0 for any other button

Examples:
    --- Code
    ["r1"] call fza_comms_fnc_mpdCell
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_control"];

(["l1", "l2", "l3", "l4", "l5", "l6", "r1", "r2", "r3", "r4", "r5", "r6"] find _control) + 1
