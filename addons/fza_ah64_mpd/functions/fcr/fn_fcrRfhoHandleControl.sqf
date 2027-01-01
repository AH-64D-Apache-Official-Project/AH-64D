/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_fcrRfhoHandleControl

Description:
    RF HO on an FCR format. R4, with FCR as the crew station's sight, opens the
    list of the members on the IDM radio's net, at R1 to R5, then T5 and T6.
    One is chosen, and SEND (R6) hands the NTS over to them. R4 without a
    member closes it, as does opening the page again.

Parameters:
    _heli     - The helicopter
    _mpdIndex - 0 left MPD, 1 right
    _control  - The button pressed
    _state    - The FCR format's page state

Returns:
    True if the button was used

Examples:
    --- Code
    if ([_heli, _mpdIndex, _control, _state] call fza_mpd_fnc_fcrRfhoHandleControl) exitWith {};
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_mpdIndex", "_control", "_state"];

if (_state getOrDefault ["rfho", 0] == 0) exitWith {
    // The ACQ list and TGT have R4 for themselves
    if (_control != "r4"
        || {(_heli getVariable ["fza_mpd_acqMenu", [false, false]]) # _mpdIndex}
        || {_state getOrDefault ["tgt", 0] != 0}
        || {_heli animationPhase "fcr_enable" != 1}
        || {([_heli, "fza_ah64_sight"] call fza_fnc_getSeatVariable) != SIGHT_FCR}) exitWith {false};
    _state set ["rfho", 1];
    _state set ["subs", []];
    _state set ["subsAll", false];
    true
};

private _buttons = ["r1", "r2", "r3", "r4", "r5", "t5", "t6"];
private _count = count ([_heli, _state] call fza_comms_fnc_subscribers);
if (_control == "r4" && {_count < 4}) exitWith {_state set ["rfho", 0]; true};
// The top buttons stay the page's own until a member needs them
if (_control in ["t5", "t6"] && {_count < 6}) exitWith {false};
private _pressed = [_heli, _control, _state, _buttons] call fza_comms_fnc_subscriberControl;
if (_pressed == 0) exitWith {
    if (_control == "b1") then {_state set ["rfho", 0]};
    false
};
// A target is handed over to one member
private _subs = _state getOrDefault ["subs", []];
if (count _subs > 1) then {_state set ["subs", [_subs select -1]]};
if (_pressed == 1) exitWith {true};

private _data = [_heli] call fza_mpd_fnc_fcrRfhoData;
private _members = ([_heli, _state] call fza_comms_fnc_subscribers) select {_x # 2};
if (_data isEqualTo [] || {_members isEqualTo []}) exitWith {true};
[_heli, MSG_RFHO, _data, _members apply {_x select [0, 2]}, ([_heli] call fza_comms_fnc_sendNet) # 0] call fza_comms_fnc_msgSend;
_state set ["rfho", 0];
true
