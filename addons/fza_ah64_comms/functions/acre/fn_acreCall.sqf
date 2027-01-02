/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acreCall

Description:
    The only way the aircraft calls ACRE. A function that is missing, stops with a script error, or answers with
    something unusable gives the default instead, and is logged once.

    A script error would otherwise end everything that led to the call as well. One that keeps failing is left alone for
    10 seconds, then for twice as long each time, except where nothing else can take its place.

Parameters:
    _function - The name of the ACRE function
    _args     - What to call it with (default: [])
    _default  - What to return when there is no usable answer. Omitted, the answer is not looked at.
    _also     - Examples of the other types the answer can be of (default: [])

Returns:
    The answer, or the default

Examples:
    --- Code
    ["acre_api_fnc_getVehicleRacks", [_heli], []] call fza_comms_fnc_acreCall
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#define REST_FIRST 10
#define REST_MOST 300
params ["_function", ["_args", []], "_default", ["_also", []]];

if (isNil "fza_comms_acreLogged") then {
    fza_comms_acreLogged = [];
    fza_comms_acreFailed = createHashMap;
};
private _useless = {
    params ["_why"];
    if (_why != "" && {!(_function in fza_comms_acreLogged)}) then {
        fza_comms_acreLogged pushBack _function;
        diag_log text format ["[AH-64D] COMMS: %1 %2", _function, _why];
    };
    if (isNil "_default") then {nil} else {_default}
};

private _code = missionNamespace getVariable _function;
if (isNil "_code" || {!(_code isEqualType {})}) exitWith {"is missing" call _useless};

// This one is many functions in one
private _what = if (_function == "acre_sys_data_fnc_dataEvent") then {_function + (_args param [1, ""])} else {_function};
(fza_comms_acreFailed getOrDefault [_what, [0, 0]]) params ["_until", "_rest"];
// A key's release is always passed on, and without the signal no radio would be heard
if (diag_tickTime < _until && {!("KeyPressUp" in _function)} && {!("getSignalCore" in _function)}) exitWith {"" call _useless};

private _answer = nil;
private _finished = false;
// A script error ends everything up to the nearest isNil. Kept straight from the call, no answer at all would be one too
isNil {
    _answer = ([0] apply {_args call _code}) param [0];
    _finished = true;
};
if (!_finished) exitWith {
    _rest = ((2 * _rest) max REST_FIRST) min REST_MOST;
    fza_comms_acreFailed set [_what, [diag_tickTime + _rest, _rest]];
    "stopped with a script error" call _useless
};
if (_rest > 0) then {fza_comms_acreFailed deleteAt _what};

if (isNil "_default") exitWith {nil};
if (isNil "_answer" || {_answer isEqualTypeAny [objNull, locationNull] && {isNull _answer}}) exitWith {_default};
if !(_answer isEqualTypeAny ([_default] + _also)) exitWith {
    format ["answered with %1, not %2", typeName _answer, typeName _default] call _useless
};
if (_answer isEqualType 0 && {!finite _answer}) exitWith {"answered with no real number" call _useless};
_answer
