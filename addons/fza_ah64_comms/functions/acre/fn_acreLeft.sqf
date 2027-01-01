/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acreLeft

Description:
    Stops anything the player was transmitting, and gives ACRE back the personal radio after the aircraft's.

Parameters:
    None

Returns:
    Nothing

Examples:
    --- Code
    call fza_comms_fnc_acreLeft
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
[objNull, false] call fza_comms_fnc_acreTalk;
[false] call fza_comms_fnc_acreIntercom;
if !(isClass (configFile >> "CfgPatches" >> "acre_main")) exitWith {};
// ACRE leaves this undefined for a player who carries no radio, and then fails on it
[{
    if (isNil "ACRE_ACTIVE_RADIO") then {ACRE_ACTIVE_RADIO = ""};
}, [], 2] call CBA_fnc_waitAndExecute;
