/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acreSync

Description:
    Brings the player's ACRE radios in line with the aircraft: tuned, listened to as the crew station's volume knobs
    are set, each at its own volume for this player only, and the selected radio as the one transmitted on.

    Runs twice a second and on every change, and only changes what differs, so it also picks up radios ACRE builds late
    and anything changed from outside the aircraft's controls.

Parameters:
    _heli   - The helicopter the player is flying
    _select - Make the selected radio ACRE's current one, as on a change or when boarding (default: false)

Returns:
    Nothing

Examples:
    --- Code
    [_heli, true] call fza_comms_fnc_acreSync
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", ["_select", false]];
if !(["racks"] call fza_comms_fnc_acreReady) exitWith {};

private _seat = [_heli] call fza_fnc_getSeat;
if (isNil "_seat") exitWith {};

private _rts = [_heli, _seat] call fza_comms_fnc_rts;
private _uses = ["use"] call fza_comms_fnc_acreReady;
private _usable = [];
private _listed = false;
{
    private _radios = missionNamespace getVariable [_x, 0];
    if (_radios isEqualType []) then {_usable append _radios; _listed = true};
} forEach ["ACRE_ACCESSIBLE_RACK_RADIOS", "ACRE_HEARABLE_RACK_RADIOS"];
if (!_listed) then {_usable = ["acre_api_fnc_getCurrentRadioList", [], []] call fza_comms_fnc_acreCall};
// One of the crew is enough to keep the radios tuned
private _tunes = player == driver _heli || {!isPlayer driver _heli};
// Changes are sent as they are made, so after the first time the radios are only checked in turn
fza_comms_tuneTurn = (fza_comms_tuneTurn + 1) % count COMMS_RADIO_NAMES;
private _changed = false;
private _current = "";
{
    private _radio = _forEachIndex;
    private _id = [_heli, _radio] call fza_comms_fnc_acreRadio;
    if (_id == "") then {continue};
    if (_select || {_tunes && {_radio == fza_comms_tuneTurn || {!(fza_comms_tuned # _radio)}}}) then {
        fza_comms_tuned set [_radio, [_heli, _radio] call fza_comms_fnc_acreTune];
    };
    if (_radio == _rts) then {_current = _id};

    private _monitored = [_heli, _radio, _seat] call fza_comms_fnc_monitored;
    if (_uses && _monitored && {!(_id in _usable)} && {!(["use" + _id, true] call fza_comms_fnc_acreTried)}) then {
        ["acre_sys_rack_fnc_startUsingMountedRadio", [_heli, player, _id]] call fza_comms_fnc_acreCall;
        _changed = true;
    };
    if (_uses && !_monitored && {_id in _usable} && {!(["use" + _id, false] call fza_comms_fnc_acreTried)}) then {
        ["acre_sys_rack_fnc_stopUsingMountedRadio", [_heli, player, _id]] call fza_comms_fnc_acreCall;
        _changed = true;
    };
    if (_monitored) then {[_id, [_heli, _radio, _seat] call fza_comms_fnc_volume, _tunes] call fza_comms_fnc_acreVolume};
} forEach COMMS_RADIO_NAMES;

if (_current == "" || {!(["select"] call fza_comms_fnc_acreReady)}) exitWith {};
private _taken = diag_tickTime < fza_comms_selectUntil
    && {(["acre_api_fnc_getCurrentRadio", [], ""] call fza_comms_fnc_acreCall) != _current}
    && {!ACRE_KEY_HELD};
if (_changed || _select || _taken) then {
    ["acre_api_fnc_setCurrentRadio", [_current], false] call fza_comms_fnc_acreCall;
};
