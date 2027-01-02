/* ----------------------------------------------------------------------------
Function: fza_audio_fnc_playAdvisory

Description:

Parameters:
    _heli: object - the apache the player is in

Returns:
    No returns

Examples:
    [_heli] call fza_audio_fnc_playAdvisory;

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli"];

playSoundUI ["fza_ah64_flight_control", [_heli] call fza_audio_fnc_volume];
