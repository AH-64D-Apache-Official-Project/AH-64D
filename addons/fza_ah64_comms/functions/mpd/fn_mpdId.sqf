/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_mpdId

Description:
    A subscriber ID as the pages show it, always two characters.

Parameters:
    _id - The subscriber ID, "" for none

Returns:
    String

Examples:
    --- Code
    ["2"] call fza_comms_fnc_mpdId
    // => "02"
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_id"];

if (_id == "") exitWith {"? "};
if (count _id > 1) exitWith {_id};
if (_id regexMatch "[0-9]") then {"0" + _id} else {_id + " "}
