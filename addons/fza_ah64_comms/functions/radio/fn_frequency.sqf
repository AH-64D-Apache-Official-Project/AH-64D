/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_frequency

Description:
    Reads a frequency as entered by the crew.

Parameters:
    _text  - The text, in MHz
    _radio - The radio it is for: 0 VHF, 1 UHF, 2 FM1, 3 FM2

Returns:
    Number - MHz, -1 when it is not a frequency the radio can be tuned to

Examples:
    --- Code
    ["127.5", 0] call fza_comms_fnc_frequency
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_text", "_radio"];

private _characters = toArray _text;
if (_characters isEqualTo [] || {_characters findIf {!(_x == 46 || (_x >= 48 && _x <= 57))} != -1} || {{_x == 46} count _characters > 1}) exitWith {-1};

private _frequency = parseNumber _text;
(COMMS_BANDS # _radio) params ["_from", "_to"];
if (_frequency < _from - 0.001 || {_frequency > _to + 0.001}) exitWith {-1};
// In whole steps, so every aircraft has exactly the same number for it
private _steps = _frequency / COMMS_STEP;
if (abs (_steps - round _steps) > 0.05) exitWith {-1};
parseNumber (_frequency toFixed 3)
