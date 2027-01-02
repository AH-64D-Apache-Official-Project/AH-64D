/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_sendNet

Description:
    What a crew member's data goes out on: the radio their crew station has selected for IDM, if it has a net.

Parameters:
    _heli - The helicopter

Returns:
    Array - [radio, net number], the net 0 when it has none

Examples:
    --- Code
    [_heli] call fza_comms_fnc_sendNet
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli"];

private _radio = [_heli] call fza_comms_fnc_idm;
[_radio, ([_heli, _radio] call fza_comms_fnc_radio) # 0 # TUNE_NET]
