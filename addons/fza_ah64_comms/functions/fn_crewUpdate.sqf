/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_crewUpdate

Description:
    Twice a second for a player: takes over the radios on boarding or changing crew station, keeps them right while
    aboard, and lets go of them on leaving.

Parameters:
    None

Returns:
    Nothing

Examples:
    --- Code
    call fza_comms_fnc_crewUpdate
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"

private _heli = vehicle player;
private _seat = if (alive player && {_heli isKindOf "fza_ah64base"} && {alive _heli}) then {[_heli] call fza_fnc_getSeat} else {nil};
private _now = if (isNil "_seat") then {[objNull, ""]} else {[_heli, _seat]};
private _new = _now isNotEqualTo fza_comms_seat;
if (_new) then {
    fza_comms_seat = _now;
    fza_comms_acreAsked = createHashMap;
    fza_comms_tuned = [false, false, false, false];
    fza_comms_selectUntil = diag_tickTime + COMMS_SELECT_HOLD;
    call fza_comms_fnc_acreLeft;
};
call fza_comms_fnc_keyWatch;
if (isNil "_seat") exitWith {};

[_heli, _new] call fza_comms_fnc_acreSync;
[round (2 * (_heli animationPhase (_seat + "_comm_ics"))), _heli] call fza_comms_fnc_acreIntercom;
[_heli] call fza_comms_fnc_chatChannel;
if (diag_tickTime > fza_comms_bindNext) then {
    fza_comms_bindNext = diag_tickTime + COMMS_DIRECTORY_INTERVAL;
    [_heli] call fza_comms_fnc_netBind;
    [_heli] call fza_comms_fnc_presetShare;
};
[_heli] call fza_comms_fnc_ufdUpdate;

// A target handed over is given up once it is destroyed, as this aircraft may have no radar to find that out
(_heli getVariable ["fza_ah64_fcrNts", []]) params [["_target", objNull], "", "", ["_scanned", -1]];
if (_scanned >= 0 && {!alive _target}) then {
    [_heli, "fza_ah64_fcrNts", [objNull, [0, 0, 0], []]] call fza_fnc_updateNetworkGlobal;
};

// One tone for what has come in since the last time, and none for what was there on boarding
private _advisories = _heli getVariable ["fza_comms_advisories", []];
if (!_new && {_advisories findIf {(_x # 3) && {(_x # 2) > fza_comms_toneUntil}} != -1}) then {
    playSoundUI ["fza_ah64_msg_tone", [_heli] call fza_audio_fnc_volume];
};
{fza_comms_toneUntil = fza_comms_toneUntil max (_x # 2)} forEach _advisories;
