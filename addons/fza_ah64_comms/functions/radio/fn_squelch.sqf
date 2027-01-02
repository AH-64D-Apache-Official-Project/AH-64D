/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_squelch

Description:
    Whether a radio's squelch is on, which keeps signals too weak to be understood out of the headsets. It is the
    aircraft's, the same for both crew stations.

Parameters:
    _heli  - The helicopter
    _radio - 0 VHF, 1 UHF, 2 FM1, 3 FM2

Returns:
    Boolean

Examples:
    --- Code
    [_heli, 0] call fza_comms_fnc_squelch
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "_radio"];

(_heli getVariable ["fza_comms_squelch_" + str _radio, true]) isEqualTo true
