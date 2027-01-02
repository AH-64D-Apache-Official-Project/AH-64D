/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_callSign

Description:
    A free five character call sign made from a name: its first three letters and its number, so "Gunslinger 1-2"
    gives GUN12. Alpha, Bravo and Charlie are ALP, BRV and CHR. When it is taken, the number goes up until one is free,
    1 to 8 in each platoon while there are any. A name without latin letters gives AH.

Parameters:
    _name  - The name, a group's or a call sign
    _taken - Call signs in use (default: [])
    _exact - The name is a call sign, used as it is when free (default: false)

Returns:
    String, "" when none is free

Examples:
    --- Code
    ["Gunslinger 1-2", ["GUN12"]] call fza_comms_fnc_callSign
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params [["_name", "", [""]], ["_taken", [], [[]]], ["_exact", false]];

private _characters = toArray toUpperANSI _name;
private _isLetter = {_x >= 65 && _x <= 90};
private _isDigit  = {_x >= 48 && _x <= 57};

private _clean = (toString (_characters select {call _isLetter || {call _isDigit}})) select [0, CALLSIGN_LENGTH];
if (_exact && {count _clean >= CALLSIGN_MIN} && {!(_clean in _taken)}) exitWith {_clean};

private _word = toString (_characters select _isLetter);
private _letters = (COMPANY_NAMES param [COMPANY_NAMES findIf {(_x # 0) == _word}, ["", _word select [0, 3]]]) # 1;
private _digits  = (toString (_characters select _isDigit)) select [0, 2];
if (_letters == "") then {_letters = "AH"};
// One letter takes two digits, as a call sign has at least three characters
private _pad = {if (count _letters == 1 && {count _this == 1}) then {"0" + _this} else {_this}};
_digits = _digits call _pad;
if (_digits != "" && {!((_letters + _digits) in _taken)}) exitWith {_letters + _digits};

private _numbers = [];
private _first = (parseNumber _digits) max 0;
for "_i" from 0 to 98 do {_numbers pushBack ((_first + _i) mod 99 + 1)};
private _inPlatoon = {(_this mod 10) >= 1 && {(_this mod 10) <= PLATOON_AIRCRAFT}};
_numbers = (_numbers select {_x call _inPlatoon}) + (_numbers select {!(_x call _inPlatoon)});
private _free = _numbers findIf {!((_letters + (str _x call _pad)) in _taken)};
if (_free == -1) exitWith {""};
_letters + (str (_numbers # _free) call _pad)
