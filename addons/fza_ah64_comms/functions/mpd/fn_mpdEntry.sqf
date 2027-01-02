/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_mpdEntry

Description:
    Asks for a frequency, call sign, subscriber ID, unit ID or text on the KU, and takes only a valid one.

Parameters:
    _heli     - The helicopter
    _state    - The page's state, drawn again once it is entered
    _prompt   - What the KU shows
    _kind     - "FREQ", "CALLSIGN", "ID", "UNIT", "SEARCH" or "TEXT"
    _callback - Called with [value, _args, _heli]
    _args     - Anything the callback needs
    _radio    - For "FREQ": the radio whose range it has to be in
    _start    - What is on the KU to begin with

Returns:
    Nothing

Examples:
    --- Code
    [_heli, _state, "VHF FREQ", "FREQ", {params ["_frequency", "_args", "_heli"]}, [], 0] call fza_comms_fnc_mpdEntry
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_state", "_prompt", "_kind", "_callback", ["_args", []], ["_radio", 0], ["_start", ""]];

private _checker = {
    params ["_input", "_user"];
    _user params ["", "_kind", "", "", "_radio"];
    private _text = toUpperANSI trim _input;
    switch (_kind) do {
        case "FREQ": {
            private _frequency = [_text, _radio] call fza_comms_fnc_frequency;
            if (_frequency < 0) exitWith {[false]};
            [true, _frequency]
        };
        case "CALLSIGN": {
            private _clean = [_text, [], true] call fza_comms_fnc_callSign;
            [_clean == _text, _text]
        };
        case "ID": {[_text in (call fza_comms_fnc_subscriberIds), _text]};
        case "UNIT": {[_text != "" && {count _text <= UNIT_LENGTH}, _text]};
        case "TEXT": {[count _text <= TEXT_LENGTH, _text]};
        default {[true, _text]};
    }
};
private _entered = {
    params ["_value", "_user", "_heli"];
    _user params ["_state", "", "_callback", "_args"];
    [_value, _args, _heli] call _callback;
    _state set ["nextDraw", 0];
};
[_heli, _prompt, _entered, _checker, [_state, _kind, _callback, _args, _radio], _start] call fza_ku_fnc_addPrompt;
