/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_presetShare

Description:
    Tells every machine which FM frequencies this aircraft's presets start with. ACRE's channels can differ between
    machines: a mission can give each side its own, and the server can be without ACRE.

Parameters:
    _heli - The helicopter the player is flying

Returns:
    Nothing

Examples:
    --- Code
    [_heli] call fza_comms_fnc_presetShare
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli"];

// One of the crew is enough
private _players = crew _heli select {alive _x && {isPlayer _x}};
if ((_players param [0, objNull]) != player) exitWith {};

private _fm = [];
for "_preset" from 1 to PRESET_COUNT do {_fm pushBack ([_heli, _preset] call fza_comms_fnc_presetFm)};
if ((_heli getVariable ["fza_comms_presetFm", []]) isNotEqualTo _fm) then {_heli setVariable ["fza_comms_presetFm", _fm, true]};
