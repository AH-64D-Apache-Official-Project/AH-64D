/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_aircraftInit

Description:
    Adds a new aircraft to the directory on this machine. The server gives it a subscriber ID once it is crewed.

Parameters:
    _heli - The helicopter

Returns:
    Nothing

Examples:
    --- Code
    [_heli] call fza_comms_fnc_aircraftInit
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli"];

fza_comms_aircraft pushBackUnique _heli;
