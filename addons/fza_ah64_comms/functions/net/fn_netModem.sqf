/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_netModem

Description:
    How one of the aircraft's nets sends: whether received messages are acknowledged by themselves, and how often a
    message that is not acknowledged is sent again.

Parameters:
    _heli - The helicopter
    _net  - 1 to 8

Returns:
    Array - [acknowledge automatically, retries]

Examples:
    --- Code
    [_heli, 1] call fza_comms_fnc_netModem
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "_net"];

(_heli getVariable ["fza_comms_netModem_" + str _net, []]) params [["_ack", true, [true]], ["_retries", 2, [0]]];
[_ack, (_retries max 0) min 2]
