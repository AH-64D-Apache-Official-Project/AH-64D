/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_fcrRfhoDraw

Description:
    Writes the members RF HO can hand the NTS over to, or why there are none. Without a radar, whether the FCR sight has a
    target that was handed over.

Parameters:
    _heli     - The helicopter
    _mpdIndex - 0 left MPD, 1 right
    _state    - The FCR format's page state

Returns:
    True while RF HO is open, when its members have the ACQ list's values

Examples:
    --- Code
    [_heli, 0, _state] call fza_mpd_fnc_fcrRfhoDraw
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_mpd\headers\mfdConstants.h"
#include "\fza_ah64_controls\headers\systemConstants.h"
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_mpdIndex", "_state"];

private _radar    = _heli animationPhase "fcr_enable" == 1;
private _fcrSight = ([_heli, "fza_ah64_sight"] call fza_fnc_getSeatVariable) == SIGHT_FCR;
if (!_radar || {!_fcrSight}) then {_state set ["rfho", 0]};
if (_state getOrDefault ["rfho", 0] == 0) exitWith {
    private _handed = !_radar && {_fcrSight} && {!isNull ((_heli getVariable ["fza_ah64_fcrNts", []]) param [0, objNull])};
    _heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_FCR_RFHO), [0, -1] select _handed];
    false
};

([_heli] call fza_comms_fnc_sendNet) params ["_radio", "_net"];
private _target = ([_heli] call fza_mpd_fnc_fcrRfhoData) isNotEqualTo [];
private _notice = "";
if (!_target) then {_notice = "NO TARGET"};
private _members = [_heli, _state] call fza_comms_fnc_subscribers;
if (_members isEqualTo []) then {
    _notice = format [["NO PRI ON %1 NET", "NO NET ON %1"] select (_net == COMMS_NET_NONE), COMMS_RADIO_NAMES # _radio];
};
_heli setUserMFDText [MFD_INDEX_OFFSET(MFD_TEXT_IND_FCR_RFHO), _notice];
_heli setUserMFDValue [MFD_INDEX_OFFSET(MFD_IND_FCR_RFHO), [1, 2] select (_notice != "")];
[_heli, _mpdIndex, _state, _target] call fza_comms_fnc_subscriberDraw;
true
