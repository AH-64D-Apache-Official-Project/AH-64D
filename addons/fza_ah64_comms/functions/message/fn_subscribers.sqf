/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_subscribers

Description:
    The primary members of the net a crew member's data goes out on, and which are chosen. A page chooses all of them
    or none to start with, and the buttons pressed since are the exceptions, so those that join the net while it is
    open fit in.

Parameters:
    _heli - The helicopter
    _state - The page's state: "subsAll" everyone chosen to start with, "subs" the call signs pressed

Returns:
    Array of [helicopter, call sign, chosen]

Examples:
    --- Code
    [_heli, _state] call fza_comms_fnc_subscribers
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_state"];

private _net = ([_heli] call fza_comms_fnc_sendNet) # 1;
private _all = _state getOrDefault ["subsAll", false];
private _pressed = _state getOrDefault ["subs", []];
(([_heli, _net] call fza_comms_fnc_net) select {_x param [NET_PRI, false]}) apply {
    [_x # NET_HELI, _x # NET_CALLSIGN, _all isNotEqualTo ((_x # NET_CALLSIGN) in _pressed)]
}
