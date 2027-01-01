/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_ufdUpdate

Description:
    Works out the four radio rows of the player's up-front display, for fza_ufd_fnc_update to write. Each row has a
    triangle for the player's crew station and one to its right for the other: filled for the radio it transmits on,
    hollow for one it hears. Left of them is the radio selected for IDM: a block with a diamond cut out of it for the
    player's crew station, the diamond for the other, a whole block for both. An asterisk after the frequency shows that
    the radio's squelch is on.

Parameters:
    _heli - The helicopter

Returns:
    Nothing

Examples:
    --- Code
    [_heli] call fza_comms_fnc_ufdUpdate
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli"];

private _seat = [_heli] call fza_fnc_getSeat;
if (isNil "_seat") exitWith {};
private _other = ["plt", "cpg"] select (_seat == "plt");
private _mark = {
    params ["_radio", "_who"];
    if (([_heli, _who] call fza_comms_fnc_rts) == _radio) exitWith {UFD_MARK_RTS};
    [UFD_MARK_NONE, UFD_MARK_MONITORED] select ([_heli, _radio, _who] call fza_comms_fnc_monitored)
};
private _power = ["L", "N", "H", "O"] param [_heli getVariable ["fza_comms_fm1Power", COMMS_FM1_NORM], "N"];

private _rows = [];
for "_radio" from 0 to COMMS_RADIO_COUNT - 1 do {
    ([_heli, _radio] call fza_comms_fnc_radio) params ["_current", "_last"];
    private _net = _current # TUNE_NET;
    _rows pushBack [
        format ["   %1 %2%3 %4   %5 %6 %7",
            COMMS_RADIO_SHORT # _radio,
            [(_current # TUNE_FREQ) toFixed 3, 7] call fza_fnc_padString,
            [" ", "*"] select ([_heli, _radio] call fza_comms_fnc_squelch),
            [_current # TUNE_NAME, 5, true] call fza_fnc_padString,
            [" ", _power] select (_radio == COMMS_FM1),
            ["L" + str _net, "  "] select (_net == COMMS_NET_NONE),
            [(_last # TUNE_FREQ) toFixed 3, 7] call fza_fnc_padString
        ],
        3 * ([_radio, _seat] call _mark) + ([_radio, _other] call _mark)
    ];
};
_heli setVariable ["fza_comms_ufd", _rows];
_heli setVariable ["fza_comms_ufdIdm", [_seat, _other] apply {[_heli, _x] call fza_comms_fnc_idm}];
