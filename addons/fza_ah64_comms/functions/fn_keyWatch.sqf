/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_keyWatch

Description:
    Ends a transmission whose key is no longer held, as its release can be lost while another display has the keyboard.
    Not while a dialog or the map is open, when a held key can't be told from one let go.

Parameters:
    None

Returns:
    Nothing

Examples:
    --- Code
    call fza_comms_fnc_keyWatch
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
// Checks in a row without the key
#define KEY_GONE 2

if (!fza_comms_talking && {!fza_comms_intercomTalking}) exitWith {fza_comms_keyGone = [-1, -1]};
private _blind = dialog || {visibleMap};
{
    _x params ["_key", "_on", "_stop"];
    private _gone = fza_comms_keyGone # _forEachIndex;
    // Started by something other than the key until the key has been seen
    _gone = switch (true) do {
        case (!_on): {-1};
        case (inputAction _key > 0): {0};
        case (_blind || {_gone < 0}): {_gone};
        default {_gone + 1};
    };
    if (_gone >= KEY_GONE) then {
        call _stop;
        _gone = -1;
    };
    fza_comms_keyGone set [_forEachIndex, _gone];
} forEach [
    ["fza_ah64_commsRadio", fza_comms_talking, {[objNull, false] call fza_comms_fnc_acreTalk}],
    ["fza_ah64_commsIcs", fza_comms_intercomTalking, {[false] call fza_comms_fnc_acreIntercom}]
];
