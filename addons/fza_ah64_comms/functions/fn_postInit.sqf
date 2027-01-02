/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_postInit

Description:
    Starts the communications on this machine: the directory on the server, the crew's radios on each player's.

Parameters:
    None

Returns:
    Nothing

Examples:
    --- Code
    call fza_comms_fnc_postInit
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"

if (isServer) then {
    ["fza_comms_request", {_this call fza_comms_fnc_memberSet}] call CBA_fnc_addEventHandler;
    [{call fza_comms_fnc_memberUpdate}, COMMS_DIRECTORY_INTERVAL] call CBA_fnc_addPerFrameHandler;
};
["fza_comms_netSet", {_this call fza_comms_fnc_netSet}] call CBA_fnc_addEventHandler;
["fza_comms_presetSet", {_this call fza_comms_fnc_presetSet}] call CBA_fnc_addEventHandler;
["fza_comms_presetReplace", {_this call fza_comms_fnc_presetReplace}] call CBA_fnc_addEventHandler;
["fza_comms_msg", {_this call fza_comms_fnc_msgReceive}] call CBA_fnc_addEventHandler;
["fza_comms_ack", {_this call fza_comms_fnc_msgAck}] call CBA_fnc_addEventHandler;
["fza_comms_msgDelete", {_this call fza_comms_fnc_msgDelete}] call CBA_fnc_addEventHandler;
["fza_comms_advisory", {_this call fza_comms_fnc_advisory}] call CBA_fnc_addEventHandler;
[{call fza_comms_fnc_msgUpdate}, COMMS_SYNC_INTERVAL] call CBA_fnc_addPerFrameHandler;
if (!hasInterface) exitWith {};

["fza_comms_notice", {_this call fza_comms_fnc_notice}] call CBA_fnc_addEventHandler;
[{call fza_comms_fnc_crewUpdate}, COMMS_SYNC_INTERVAL] call CBA_fnc_addPerFrameHandler;
