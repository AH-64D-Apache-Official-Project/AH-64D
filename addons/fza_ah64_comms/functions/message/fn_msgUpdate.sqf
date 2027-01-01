/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_msgUpdate

Description:
    Tries again the messages sent from this machine that weren't acknowledged in time, and tells the crew when one has run
    out of tries.

Parameters:
    None

Returns:
    Nothing

Examples:
    --- Code
    call fza_comms_fnc_msgUpdate
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
if (fza_comms_pending isEqualTo []) exitWith {};

private _keep = [];
private _late = [];
{
    if (diag_tickTime < _x # 6) then {_keep pushBack _x} else {_late pushBack _x};
} forEach fza_comms_pending;
fza_comms_pending = _keep;
{
    _x params ["_id", "_heli", "_radio", "_message", "_members", "_retries"];
    if (!alive _heli) then {continue};
    if (_retries <= 0) then {
        // One for each radio, not for each message
        private _text = "XMIT NAK " + (COMMS_RADIO_SHORT # _radio);
        [_heli, _text, _text, true] call fza_comms_fnc_advisory;
        continue;
    };
    fza_comms_pending pushBack [_id, _heli, _radio, _message, _members, _retries - 1, diag_tickTime + MSG_ACK_WAIT];
    {
        _x params ["_to"];
        if (!isNull _to) then {["fza_comms_msg", [_to, _message], _to] call CBA_fnc_targetEvent};
    } forEach +_members;
} forEach _late;
