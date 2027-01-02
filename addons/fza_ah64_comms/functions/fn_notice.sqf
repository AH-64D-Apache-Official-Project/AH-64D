/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_notice

Description:
    Keeps what the server had to say about a request from this aircraft's crew, for the COM page to show.

Parameters:
    _heli     - The helicopter
    _what     - "TAKEN": the call sign or subscriber ID was in use
    _callSign - The call sign given instead
    _id       - The subscriber ID given instead

Returns:
    Nothing

Examples:
    --- Code
    [_heli, "TAKEN", "GUN13", "4"] call fza_comms_fnc_notice
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "_what", "_callSign", "_id"];

_heli setVariable ["fza_comms_notice", [_what, _callSign, _id, CBA_missionTime]];
