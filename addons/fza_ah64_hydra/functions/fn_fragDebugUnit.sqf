/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_fragDebugUnit
Description: Testing only, while fza_hydra_fragDebug is on. Shows one person
    fza_hydra_fnc_fragUnit worked out, for HYDRA_DEBUG_LIFE: each trace from a
    burst to their head, body and legs, blue where cover lets all through and
    magenta where it lets none, and the fragments expected to hit and those
    that did.
Parameters: _unit     - the person
            _traces   - [[burst ASL, point ASL, share let through], ...]
            _expected - fragments expected to hit
            _hits     - fragments that did
Returns: Nothing
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_unit", "_traces", "_expected", "_hits"];

if (!hasInterface || {!(missionNamespace getVariable ["fza_hydra_fragDebug", false])} || {_traces isEqualTo []}) exitWith {};

fza_hydra_debugUnits pushBack [
    time,
    _unit,
    _traces apply {
        _x params ["_from", "_to", "_pass"];
        [ASLToAGL _from, ASLToAGL _to, [1 - _pass, 0, 1, 1]]
    },
    format ["%1 | %2", _expected toFixed 1, _hits],
    ASLToAGL (_traces # 0 # 1)
];

if (fza_hydra_debugDraw == -1) then {
    fza_hydra_debugDraw = addMissionEventHandler ["Draw3D", {call fza_hydra_fnc_fragDebugDraw}];
};
