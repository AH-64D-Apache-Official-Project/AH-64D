/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acreTried

Description:
    Whether something was already asked of ACRE a moment ago. What ACRE did not do is then asked again after 10 seconds,
    and each time it still isn't done after twice as long, as most of it is sent to every player.

Parameters:
    _what  - What it is, with the radio's ID
    _value - What was asked

Returns:
    Bool

Examples:
    --- Code
    ["tune" + _id, [_frequency, _power]] call fza_comms_fnc_acreTried
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#define RETRY_AFTER 10
#define RETRY_MOST 120
params ["_what", "_value"];

if (isNil "fza_comms_acreAsked") then {fza_comms_acreAsked = createHashMap};
private _wait = RETRY_AFTER;
private _asked = fza_comms_acreAsked getOrDefault [_what, []];
private _early = false;
if (_asked isNotEqualTo [] && {(_asked # 0) isEqualTo _value}) then {
    private _since = diag_tickTime - (_asked # 1);
    _early = _since < (_asked # 2);
    // After much longer it had been done, and something has undone it
    if (_since < 2 * (_asked # 2)) then {_wait = (2 * (_asked # 2)) min RETRY_MOST};
};
if (_early) exitWith {true};
fza_comms_acreAsked set [_what, [_value, diag_tickTime, _wait]];
false
