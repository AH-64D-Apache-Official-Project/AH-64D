/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_mpdMember

Description:
    The two lines of a member on the NET and MBR DIR pages: its call sign and name, and its subscriber ID, TM and PRI.
    Each field is always in the same place and each line is 14 characters, so they line up down the page.

Parameters:
    _callSign - Its call sign
    _name     - The name beside it (fza_comms_fnc_memberName)
    _id       - Its subscriber ID, "" for none
    _team     - Team member (default: false)
    _primary  - Primary member (default: false)

Returns:
    Array - [line, line]

Examples:
    --- Code
    ["GUN15", "SNOW", "2", true] call fza_comms_fnc_mpdMember
    // => ["GUN15 SNOW    ", "02 TM         "]
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_callSign", "_name", "_id", ["_team", false], ["_primary", false]];

private _pad = {
    params ["_text", "_length"];
    [_text, _length, true] call fza_fnc_padString
};
[
    format ["%1 %2", [_callSign, CALLSIGN_LENGTH] call _pad, [_name, COM_NAME_LENGTH] call _pad],
    [format ["%1 %2 %3", [_id] call fza_comms_fnc_mpdId, ["  ", "TM"] select _team, ["", "PRI"] select _primary], CALLSIGN_LENGTH + 1 + COM_NAME_LENGTH] call _pad
]
