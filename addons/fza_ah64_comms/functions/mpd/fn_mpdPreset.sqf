/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_mpdPreset

Description:
    Writes what every COM and NET page shows: the crew's own call sign and ID, the notice line, and the window with the
    selected preset.

Parameters:
    _heli     - The helicopter
    _mpdIndex - 0 left, 1 right
    _preset   - 1 to 10, 0 for no window
    _state    - The page's state
    _values   - What the window shows, as from fza_comms_fnc_presetItem (default: what the preset holds)

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 0, 1, _state] call fza_comms_fnc_mpdPreset
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_mpd\headers\mfdConstants.h"
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_mpdIndex", "_preset", "_state", ["_values", []]];

([_heli] call fza_comms_fnc_member) params ["_callSign", "_id"];
_heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_COM_OWN), ["?", _callSign] select (_callSign != "")];
_heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_COM_ID), ["?", _id] select (_id != "")];

(_state getOrDefault ["notice", ["", 0]]) params ["_notice", "_until"];
if (_notice == "" || {_until < diag_tickTime}) then {
    (_heli getVariable ["fza_comms_notice", ["", "", "", 0]]) params ["_what", "_given", "_givenId", "_time"];
    _notice = ["", format ["IN USE. NOW %1 ID %2", _given, _givenId]] select (_what == "TAKEN" && {CBA_missionTime - _time < COMMS_NOTICE_TIME});
};
_heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_COM_NOTICE), _notice];

if (_preset == 0) exitWith {_heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_COM_PRIMARY), 0]};
// One of the directory's has no net number until it is stored to a preset
private _netName = "L";
if (_values isEqualTo []) then {
    _values = [_heli, _preset] call fza_comms_fnc_preset;
    _netName = "L" + str (_values # PRESET_NET);
};
_values params ["_unit", "_name", "_vhf", "_uhf", "_fm1", "_fm2", "_primary", "_net"];
private _lines = [_unit, _name];
{_lines pushBack (if (_x == 0) then {"---"} else {_x toFixed 3})} forEach [_vhf, _uhf, _fm1, _fm2];
_lines pushBack _netName;
{
    _heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_COM_WINDOW + _forEachIndex), _x];
} forEach _lines;
_heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_COM_WINDOW_NET), BOOLTONUM(_net != COMMS_NET_NONE)];
_heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_COM_PRIMARY), _primary + 1];
