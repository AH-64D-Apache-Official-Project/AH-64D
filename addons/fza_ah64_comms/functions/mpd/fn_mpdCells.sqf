/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_mpdCells

Description:
    Writes the twelve cells of a COM or NET page: two lines of text beside each of L1 to L6 and R1 to R6.

Parameters:
    _heli     - The helicopter
    _mpdIndex - 0 left, 1 right
    _cells    - Hashmap of cell, 1 to 12, to [first line, second line, mark (default 0)]. The rest are blank. The mark:
                1 dimmed, 2 white with an arrow, 3 green with the arrow, for REPLACE on PRESET DIR
    _selected - The boxed cell, 0 for none (default)

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 0, createHashMapFromArray [[1, ["GUN12", "2 TM"]]], 1] call fza_comms_fnc_mpdCells
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_mpd\headers\mfdConstants.h"
params ["_heli", "_mpdIndex", "_cells", ["_selected", 0]];

private _fit = 0;
for "_i" from 0 to 11 do {
    (_cells getOrDefault [_i + 1, []]) params [["_line1", ""], ["_line2", ""], ["_mark", 0]];
    _heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_COM_CELL + 2 * _i), _line1];
    _heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_COM_CELL + 2 * _i + 1), _line2];
    _heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_COM_DIM + _i), _mark];
    if (_i + 1 == _selected) then {_fit = count _line1 max count _line2};
};
_heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_COM_BOX), _fit];
_heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_COM_SELECTED), _selected];
