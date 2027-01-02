/* ----------------------------------------------------------------------------
Function: fza_audio_fnc_audioInit

Description:
    Initialize public variables on mission startup
    To set up information accessible by all crew members

Parameters:
    _heli - The helicopter upon which to execute the code

Returns:
    No returns

Examples:

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params["_heli"];

_heli setVariable ["fza_audio_ase_message",     ""];
_heli setVariable ["fza_audio_warning_message", ""];
_heli setVariable ["fza_audio_caution",         false];
_heli setVariable ["fza_audio_funcHook",        scriptNull];

//Todo
//Creation of interactable coms panel
//need either a scroll wheel interact or cycle interact 10-100%

//Coms Panel Squelch
_heli setVariable ["fza_ah64_radioSquelch", createHashMapFromArray
    [ ["VHF",true],["UHF",true],["FM1",true],["FM2",true]], true];
