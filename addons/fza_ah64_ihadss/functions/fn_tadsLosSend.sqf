/* ----------------------------------------------------------------------------
Function: fza_ihadss_fnc_tadsLosSend

Description:
    Sends where the TADS is aimed from the machine turning it to the other
    crew station (fza_ihadss_fnc_tadsLos), as the point in the world its line
    of sight reaches. Each machine looks at that point from its own copy of
    the aircraft, so neither its position nor its attitude there matters.

    Sent at most TADS_LOS_SEND_PERIOD apart while the line of sight moves off
    the last point sent, at once when this machine takes the TADS over, and
    every TADS_LOS_KEEPALIVE, so a point sent by a machine that briefly took
    the TADS for its own does not stand. Not sent without a player in both
    crew stations.

    Sets the TADS angles from the line of sight on the pilot's machine with a
    player CPG, where fza_fnc_weaponTurretAim does not. Run each frame before
    anything else uses the line of sight, outside the render passes, where the
    camera commands describe another camera.

Parameters:
    _heli - The helicopter

Returns:
    Nothing

Examples:
    --- Code
    [_heli] call fza_ihadss_fnc_tadsLosSend
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli"];

([_heli] call fza_ihadss_fnc_tadsLos) params ["_pos", "_dir", "_driving"];

private _playerCpg = isPlayer gunner _heli;
if (_playerCpg && {player != gunner _heli}) then {
    (_heli vectorWorldToModelVisual _dir) params ["_mx", "_my", "_mz"];
    _heli setVariable ["fza_ah64_tadsAzimuth",   _mx atan2 _my];
    _heli setVariable ["fza_ah64_tadsElevation", asin ((_mz max -1) min 1)];
};

private _send = isMultiplayer && {_driving} && {_playerCpg} && {isPlayer driver _heli};
private _was  = _heli getVariable ["fza_ihadss_tadsLosSending", false];
if (_was isNotEqualTo _send) then {_heli setVariable ["fza_ihadss_tadsLosSending", _send]};
if !_send exitWith {};

(_heli getVariable ["fza_ihadss_tadsLosSent", []]) params [["_sentAt", -1e6], ["_sentPoint", [0, 0, 0]]];
private _since = diag_tickTime - _sentAt;
if (_was && {_since < TADS_LOS_SEND_PERIOD}) exitWith {};
if (_was && {_since < TADS_LOS_KEEPALIVE} && {_dir vectorDistance (_pos vectorFromTo _sentPoint) <= TADS_LOS_SEND_MIN}) exitWith {};

// What the line of sight reaches: anything near enough to be checked, else the ground, else as far as it goes
private _hit   = lineIntersectsSurfaces [_pos, _pos vectorAdd (_dir vectorMultiply TADS_AIM_OBJECTS), _heli, objNull, true, 1, "VIEW", "NONE"];
private _point = if (_hit isNotEqualTo []) then {_hit # 0 # 0} else {
    private _far    = _pos vectorAdd (_dir vectorMultiply TADS_AIM_MAX);
    private _ground = terrainIntersectAtASL [_pos, _far];
    [_ground, _far] select (_ground isEqualTo [0, 0, 0])
};
// Along the line of sight, so the point is exactly on it
_point = _pos vectorAdd (_dir vectorMultiply ((_pos vectorDistance _point) max TADS_AIM_MIN));

_heli setVariable ["fza_ihadss_tadsLosSent", [diag_tickTime, _point]];
_heli setVariable ["fza_ah64_tadsAim", _point + [diag_tickTime], true];
