/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_subscriberControl

Description:
    The subscriber buttons, which choose a member or not, and SEND at R6.

Parameters:
    _heli - The helicopter
    _control - The button pressed
    _state - The page's state
    _buttons - The members' buttons in order (default T5, T6 and R1 to R5)

Returns:
    Number - 0 not one of them, 1 dealt with, 2 SEND

Examples:
    --- Code
    [_heli, "t5", _state] call fza_comms_fnc_subscriberControl
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "_control", "_state", ["_buttons", ["t5", "t6", "r1", "r2", "r3", "r4", "r5"]]];

if (_control == "r6") exitWith {2};
private _index = _buttons find _control;
if (_index == -1) exitWith {0};
private _member = ([_heli, _state] call fza_comms_fnc_subscribers) param [_index, []];
if (_member isNotEqualTo []) then {
    private _pressed = +(_state getOrDefault ["subs", []]);
    private _callSign = _member # 1;
    _state set ["subs", if (_callSign in _pressed) then {_pressed - [_callSign]} else {_pressed + [_callSign]}];
};
1
