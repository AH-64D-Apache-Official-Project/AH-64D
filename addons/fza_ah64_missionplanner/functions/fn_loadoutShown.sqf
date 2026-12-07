/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_loadoutShown

Description:
    Whether the other machines that matter show the same loadout on an
    aircraft as this one (fza_mplanner_fnc_loadoutState): the server, the
    aircraft's owner and the 10 nearest players within 50 m, who could get
    in. A change made on a client reaches the other clients through the
    server, a moment after the server has it. Waits up to 2 seconds for the
    answers. Scheduled only.

Parameters:
    _heli    - The aircraft
    _replyTo - An object local to this machine, for the answer

Returns:
    True if every machine asked showed the same

Examples:
    [_heli, player] call fza_mplanner_fnc_loadoutShown

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params [["_heli", objNull, [objNull]], ["_replyTo", objNull, [objNull]]];

if (isNull _heli || {!canSuspend}) exitWith {false};
// Players are asked through their units; two asks reaching one machine get two answers
private _near = (allPlayers select {!local _x && {!(_x isKindOf "HeadlessClient_F")} && {_x distance _heli < 50}}) apply {[_x distance _heli, _x]};
_near sort true;
private _targets = (_near select [0, 10]) apply {_x # 1};
if (!local _heli) then {_targets pushBack _heli};
if (!isServer) then {_targets pushBack "server"};
if (_targets isEqualTo []) exitWith {true};

// Answers go in their target's place, for this ask only (fza_mplanner_state)
private _id = (_heli getVariable ["fza_mplanner_askId", 0]) + 1;
private _answers = [];
_answers resize count _targets;
_heli setVariable ["fza_mplanner_askId", _id];
_heli setVariable ["fza_mplanner_answers", [_id, _answers]];
{
    private _args = [_heli, _replyTo, _id, _forEachIndex];
    if (_x isEqualTo "server") then {
        ["fza_mplanner_askState", _args] call CBA_fnc_serverEvent;
    } else {
        ["fza_mplanner_askState", _args, _x] call CBA_fnc_targetEvent;
    };
} forEach _targets;
private _asked = diag_tickTime;
waitUntil {uiSleep 0.05; (_answers findIf {isNil "_x"}) == -1 || {diag_tickTime - _asked > 2}};
private _mine = [_heli] call fza_mplanner_fnc_loadoutState;
(_answers findIf {isNil "_x" || {_x isNotEqualTo _mine}}) == -1
