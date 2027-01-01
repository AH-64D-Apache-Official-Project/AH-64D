/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_subscriberId

Description:
    The subscriber ID that goes with a call sign. The first number is the company and the second the aircraft in it, so
    GUN11 is 1A, GUN12 is 1B and GUN21 is 2A. ALP, BRV and CHR are the three companies by name, and their first number is
    the platoon: ALP11 is 1A, BRV11 is 2A. When that is taken, it is a free one of the same company. Any other call sign
    keeps the ID it has, or gets the first free one.

Parameters:
    _callSign - The call sign
    _taken    - Subscriber IDs in use (default: [])
    _now      - The one it has (default: "")

Returns:
    String, "" when none is free

Examples:
    --- Code
    ["BRV12", ["2A"]] call fza_comms_fnc_subscriberId
    // => "2B"
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_callSign", ["_taken", []], ["_now", ""]];

private _ids = call fza_comms_fnc_subscriberIds;
private _free = _ids - _taken;
private _company = 0;
private _place = 0;
if (_callSign regexMatch "[A-Z]{1,3}[1-9][1-9]") then {
    private _digits = _callSign select [count _callSign - 2];
    private _first = parseNumber (_digits select [0, 1]);
    private _second = parseNumber (_digits select [1, 1]);
    private _named = (COMPANY_NAMES apply {_x # 1}) find (_callSign select [0, 3]);
    if (_named != -1) then {
        _company = _named + 1;
        _place = PLATOON_AIRCRAFT * (_first - 1) + _second - 1;
    } else {
        if (_first <= count COMPANY_NAMES) then {
            _company = _first;
            _place = _second - 1;
        };
    };
};
if (_company == 0) exitWith {if (_now in _free) then {_now} else {_free param [0, ""]}};

private _own = _ids select {([_x] call fza_comms_fnc_company) == _company};
private _wanted = _own param [_place, ""];
if (_wanted in _free) exitWith {_wanted};
// Those past the first platoon before one that another aircraft's call sign goes with
private _next = ((_own select [PLATOON_AIRCRAFT, count _own]) + (_own select [0, PLATOON_AIRCRAFT])) select {_x in _free};
(_next + _free) param [0, ""]
