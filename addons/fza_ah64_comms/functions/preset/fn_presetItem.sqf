/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_presetItem

Description:
    What a preset of the DTC's preset directory holds. They are numbered on from the ten on the COM page, 11 to 70.

Parameters:
    _heli - The helicopter
    _item - 1 to 60

Returns:
    Array - [unit ID, call sign, VHF, UHF, FM1, FM2, primary radio, 1 with a net or 0, number of members], a frequency
    that is not set is 0. [] for one with nothing in it

Examples:
    --- Code
    [_heli, 12] call fza_comms_fnc_presetItem
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_item"];

((_heli getVariable ["fza_comms_presetDir", []]) param [_item - 1, [[], []]]) params [["_set", []], ["_net", []]];
private _hasNet = _net param [0, false];
if (_set isEqualTo [] && !_hasNet) exitWith {[]};

private _number = PRESET_COUNT + _item;
private _values = [[format ["PRESET %1", _number], format ["PRE%1", _number], 0, 0, 0, 0, COMMS_FM1, COMMS_NET_NONE], _set] call fza_comms_fnc_presetValues;
_values set [PRESET_NET, [COMMS_NET_NONE, 1] select _hasNet];
_values pushBack count (_net param [1, []]);
_values
