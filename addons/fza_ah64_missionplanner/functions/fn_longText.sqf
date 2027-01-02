/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_longText

Description:
    Puts together a text the planner sends in pieces (sqfLongText in dom_utils.js), as the game cuts a long message off.

Parameters:
    _index - The piece's place, from 0, or -1 for the whole text (default: -1)
    _piece - The piece (default: "")

Returns:
    String - The whole text, or nothing for a piece

Examples:
    --- Code
    [0, "{""version"":1,"] call fza_mplanner_fnc_longText;
    private _json = [] call fza_mplanner_fnc_longText;
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params [["_index", -1, [0]], ["_piece", "", [""]]];

private _pieces = uiNamespace getVariable ["fza_mplanner_longText", []];
if (_index < 0) exitWith {
    uiNamespace setVariable ["fza_mplanner_longText", nil];
    _pieces joinString ""
};
if (_index == 0) then {_pieces = []};
_pieces pushBack _piece;
uiNamespace setVariable ["fza_mplanner_longText", _pieces];
