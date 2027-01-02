/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_subscriberDraw

Description:
    Writes the members to send to and whether SEND is shown (pages\com\subscribers.hpp, pages\fcr\rfho.hpp).

Parameters:
    _heli - The helicopter
    _mpdIndex - 0 left, 1 right
    _state - The page's state
    _ready - There is something to send

Returns:
    Nothing

Examples:
    --- Code
    [_heli, 0, _state, true] call fza_comms_fnc_subscriberDraw
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_mpd\headers\mfdConstants.h"
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_mpdIndex", "_state", "_ready"];

private _members = [_heli, _state] call fza_comms_fnc_subscribers;
private _any = false;
for "_i" from 0 to NET_PRI_MAX - 1 do {
    (_members param [_i, []]) params ["", ["_callSign", ""], ["_chosen", false]];
    _any = _any || _chosen;
    _heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_SUBS + _i), [_callSign] call fza_comms_fnc_callSignShort];
    _heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_SUBS + _i), [BOOLTONUM(_callSign != ""), 2] select _chosen];
};
_heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_SUBS_SEND), BOOLTONUM(_any && _ready)];
