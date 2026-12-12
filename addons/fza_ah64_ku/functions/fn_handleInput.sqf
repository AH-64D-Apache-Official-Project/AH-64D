params ["_displayOrControl", "_key", "_shift", "_ctrl", "_alt"];
#include "\a3\ui_f\hpp\definedikcodes.inc"
#include "\fza_ah64_ku\headers\constants.hpp"

disableSerialization;

if !(vehicle player isKindOf "fza_ah64base") exitWith {
    if (!isNil "fza_ku_keyDownEvent") then {
        ["KeyDown",fza_ku_keyDownEvent] call CBA_fnc_removeDisplayHandler;
        fza_ku_keyDownEvent = nil;
    };
};

private _heli = vehicle player;

if (_heli getVariable ["fza_ku_state", KU_STATE_OFF] == KU_STATE_OFF) exitWith {
    false
};

private _addChar = {
    params ["_heli", "_char"];
    private _currentInput = _heli getVariable "fza_ku_input";
    _heli setVariable ["fza_ku_state", KU_STATE_INPUT];
    if (count _currentInput < KU_MAX_CHARS) then {
        _heli setVariable ["fza_ku_input", _currentInput + _keyCode];
        [_heli] call fza_ku_fnc_updateScreen;
    };
};

if (_key == DIK_ESCAPE) exitWith {
    if (!isNil "fza_ku_keyDownEvent") then {
        ["KeyDown",fza_ku_keyDownEvent] call CBA_fnc_removeDisplayHandler;
        fza_ku_keyDownEvent = nil;
    };
};

if (_key == DIK_RETURN || _key == DIK_NUMPADENTER) exitWith {
    [_heli] call fza_ku_fnc_enter;
    true;
};

private _keyCode = _key call BIS_fnc_keyCode;

if (count _keyCode == 1) exitWith { // Is 0-9 A-Z
    [_heli, _keyCode] call _addChar;
    true;
};

private _otherKeys = createHashMapFromArray [
    [DIK_SLASH, "/"],
    [DIK_NUMPAD0, "0"],
    [DIK_NUMPAD1, "1"],
    [DIK_NUMPAD2, "2"],
    [DIK_NUMPAD3, "3"],
    [DIK_NUMPAD4, "4"],
    [DIK_NUMPAD5, "5"],
    [DIK_NUMPAD6, "6"],
    [DIK_NUMPAD7, "7"],
    [DIK_NUMPAD8, "8"],
    [DIK_NUMPAD9, "9"],
    [DIK_SPACE, " "],
    [DIK_MINUS, "-"],
    [DIK_EQUALS, "+"],
    [DIK_PERIOD, "."],
    [DIK_MULTIPLY, "*"],
    [DIK_NUMPADSTAR, "*"],
    [DIK_SUBTRACT, "-"],
    [DIK_ADD, "+"],
    [DIK_DECIMAL, "."],
    [DIK_NUMPADMINUS, "-"],
    [DIK_NUMPADPLUS, "+"],
    [DIK_NUMPADPERIOD, "."],
    [DIK_NUMPADSLASH, "/"],
    [DIK_DIVIDE, "/"]];

if (_otherKeys getOrDefault [_key, -1] isNotEqualTo -1) exitWith {
    private _keyCode = _otherKeys getOrDefault [_key, -1];
    [_heli, _keyCode] call _addChar;
    true;
};

if (_key == DIK_BACK || _key == DIK_BACKSPACE) exitWith {
    private _currentInput = _heli getVariable "fza_ku_input";
    private _newInput = _currentInput select [0, (count _currentInput - 1) max 0];
    _heli setVariable ["fza_ku_input", _newInput];
    _heli setVariable ["fza_ku_state", KU_STATE_INPUT];
    [_heli] call fza_ku_fnc_updateScreen;
    true;
};

false
