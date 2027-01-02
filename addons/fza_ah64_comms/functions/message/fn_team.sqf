/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_team

Description:
    The team members of the net on the RTS radio, who get free text and mission files.

Parameters:
    _heli - The helicopter

Returns:
    Array - of [helicopter, call sign]

Examples:
    --- Code
    [_heli] call fza_comms_fnc_team
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli"];

private _net = ([_heli] call fza_comms_fnc_sendNet) # 1;
(([_heli, _net] call fza_comms_fnc_net) select {_x param [NET_TEAM, false]}) apply {_x select [0, 2]}
