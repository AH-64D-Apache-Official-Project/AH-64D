/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_company

Description:
    The company a subscriber ID belongs to: 1A to 1Z is A company, 2A to 2Z is B company and 3A to 3I is C company.

Parameters:
    _id - The subscriber ID

Returns:
    Number - 1 to 3, 0 for an ID outside the companies

Examples:
    --- Code
    ["2A"] call fza_comms_fnc_company
    // => 2
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_id"];

if (_id regexMatch "[1-3][A-Z]") then {parseNumber (_id select [0, 1])} else {0}
