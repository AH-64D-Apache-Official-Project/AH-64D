/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_callSignShort

Description:
    A call sign where there is only room for three characters, the TSD's present position symbol and the buttons that choose
    a member: its first character and its last two.

Parameters:
    _callSign - The call sign

Returns:
    String

Examples:
    --- Code
    ["GUN15"] call fza_comms_fnc_callSignShort
    // => "G15"
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_callSign"];

if (count _callSign <= 3) exitWith {_callSign};
(_callSign select [0, 1]) + (_callSign select [count _callSign - 2])
