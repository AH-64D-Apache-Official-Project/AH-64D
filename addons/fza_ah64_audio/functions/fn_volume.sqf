/* ----------------------------------------------------------------------------
Function: fza_audio_fnc_volume

Description:
    How loud the player hears the helicopter's tones and voice messages, from
    their crew station's communication panel. MASTER sets everything, RLWR
    turns down the threat voice.

Parameters:
    _heli - The helicopter
    _rlwr - The threat voice, false when omitted

Returns:
    The volume

Examples:
    --- Code
    [_heli, true] call fza_audio_fnc_volume
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
// playSoundUI's loudest
#define VOLUME_FULL 5
params ["_heli", ["_rlwr", false]];

private _seat = [_heli] call fza_fnc_getSeat;
if (isNil "_seat") then {_seat = "plt"};
private _volume = VOLUME_FULL * (_heli animationPhase (_seat + "_comm_master"));
if (_rlwr) then {_volume = _volume * (_heli animationPhase (_seat + "_comm_rlwr"))};
_volume
