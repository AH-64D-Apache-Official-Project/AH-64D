/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_jsText

Description:
    Makes JavaScript plain ASCII. Other letters reach a page garbled through
    ExecJS, so each becomes a \uXXXX escape. They have to be inside strings.

Parameters:
    _code - JavaScript source

Returns:
    The source in plain ASCII

Examples:
    ["show('Łódź');"] call fza_mplanner_fnc_jsText

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params [["_code", "", [""]]];

private _chars = toArray _code;
if ((_chars findIf {_x > 127}) == -1) exitWith {_code};

private _hex = toArray "0123456789abcdef";
private _out = [];
{
    if (_x < 128) then {
        _out pushBack _x;
    } else {
        _out append [92, 117,
            _hex # (floor (_x / 4096)),
            _hex # ((floor (_x / 256)) % 16),
            _hex # ((floor (_x / 16)) % 16),
            _hex # (_x % 16)
        ];
    };
} forEach _chars;

toString _out
