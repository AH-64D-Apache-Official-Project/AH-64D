/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_loadoutShown

Description:
    Whether another machine shows the same loadout on an aircraft as this one
    (fza_mplanner_fnc_loadoutState). Asks the aircraft's owner, the server or
    another player, and waits up to 2 seconds for the answer. Scheduled only.

Parameters:
    _heli    - The aircraft
    _replyTo - An object local to this machine, for the answer

Returns:
    True if the other machine shows the same

Examples:
    [_heli, player] call fza_mplanner_fnc_loadoutShown

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params [["_heli", objNull, [objNull]], ["_replyTo", objNull, [objNull]]];

if (isNull _heli || {!canSuspend}) exitWith {false};
_heli setVariable ["fza_mplanner_otherState", nil];
switch (true) do {
    case (!local _heli): {["fza_mplanner_askState", [_heli, _replyTo], _heli] call CBA_fnc_targetEvent};
    case (!isServer): {["fza_mplanner_askState", [_heli, _replyTo]] call CBA_fnc_serverEvent};
    default {
        private _other = (allPlayers select {!local _x && {!(_x isKindOf "HeadlessClient_F")}}) param [0, objNull];
        if (isNull _other) then {
            _heli setVariable ["fza_mplanner_otherState", [_heli] call fza_mplanner_fnc_loadoutState];
        } else {
            ["fza_mplanner_askState", [_heli, _replyTo], _other] call CBA_fnc_targetEvent;
        };
    };
};
private _asked = diag_tickTime;
waitUntil {uiSleep 0.05; !isNil {_heli getVariable "fza_mplanner_otherState"} || {diag_tickTime - _asked > 2}};
(_heli getVariable ["fza_mplanner_otherState", []]) isEqualTo ([_heli] call fza_mplanner_fnc_loadoutState)
