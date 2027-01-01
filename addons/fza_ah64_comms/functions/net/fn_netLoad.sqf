/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_netLoad

Description:
    Gives one of the aircraft's nets what a preset of the DTC has, for the whole aircraft. Done where the aircraft is
    local.

Parameters:
    _heli  - The helicopter
    _net   - 1 to 8
    _item  - The preset's net, as in fza_comms_presetDir. [] and [false] give it what it starts with

Returns:
    Nothing

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_net", ["_item", []]];

_item params [["_on", true], ["_slots", []], ["_auto", NET_FILL_START(_net)], ["_roles", []], ["_modem", [true, 2]]];
{
    _x params ["_name", "_value", "_default"];
    _name = format ["fza_comms_net%1_%2", _name, _net];
    if ((_heli getVariable [_name, _default]) isNotEqualTo _value) then {_heli setVariable [_name, if (_value isEqualType []) then {+_value} else {_value}, true]};
} forEach [
    ["Slots", _slots, []],
    ["Auto", _auto, NET_FILL_START(_net)],
    ["Roles", _roles, []],
    ["Modem", _modem, [true, 2]],
    ["Out", [], []]
];
