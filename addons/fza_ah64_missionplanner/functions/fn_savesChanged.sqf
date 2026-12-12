/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_savesChanged

Description:
    Runs when saves change. A save list being built for the page is built again,
    and a list the page has open is refreshed.

Parameters:
    _key - Variable the saves are in

Returns:
    Nothing

Examples:
    ["fza_mplanner_saves_mission"] call fza_mplanner_fnc_savesChanged

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params [["_key", "", [""]]];

fza_mplanner_savesRevision = (missionNamespace getVariable ["fza_mplanner_savesRevision", 0]) + 1;
[createHashMapFromArray [["type", "savesChanged"], ["key", _key]]] call fza_mplanner_fnc_pageEvent;
