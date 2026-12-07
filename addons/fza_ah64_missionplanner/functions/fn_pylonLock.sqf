/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_pylonLock

Description:
    Locks every seat after a pylon change made where the aircraft and the
    gunner's turret are local (Zeus, a script, the pylon check), until it
    shows on another machine, or 15 seconds after the last change: whoever
    takes the gunner's turret before a change arrives brings their machine's
    older pylons. An apply locks the seats itself. Off with the lock seats
    setting.

Parameters:
    _heli - The aircraft

Returns:
    Nothing

Examples:
    [_heli] call fza_mplanner_fnc_pylonLock

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params [["_heli", objNull, [objNull]]];

if (isNull _heli || {!(missionNamespace getVariable ["fza_mplanner_lockSeatsOnApply", true])}) exitWith {};
if (!isNull (_heli getVariable ["fza_mplanner_applyingBy", objNull])) exitWith {};
_heli setVariable ["fza_mplanner_pylonChangeAt", diag_tickTime];
if (_heli getVariable ["fza_mplanner_pylonLocked", false]) exitWith {};
_heli setVariable ["fza_mplanner_pylonLocked", true];
// The server unlocks the seats once this lapses, as when this machine leaves
_heli setVariable ["fza_mplanner_applyUntil", CBA_missionTime + 20, true];
["fza_mplanner_lockSeats", [_heli, true], _heli] call CBA_fnc_targetEvent;

_heli spawn {
    private _heli = _this;
    waitUntil {
        uiSleep 0.5;
        private _quiet = diag_tickTime - (_heli getVariable ["fza_mplanner_pylonChangeAt", 0]);
        isNull _heli || {!local _heli} || {_quiet > 15} || {_quiet > 0.5 && {[_heli, _heli] call fza_mplanner_fnc_loadoutShown}}
    };
    if (isNull _heli) exitWith {};
    _heli setVariable ["fza_mplanner_pylonLocked", false];
    // Another machine has the aircraft now: its own lock or the server unlocks the seats
    if (!local _heli) exitWith {};
    // An apply started meanwhile unlocks the seats itself
    if (isNull (_heli getVariable ["fza_mplanner_applyingBy", objNull])) then {
        _heli setVariable ["fza_mplanner_applyUntil", 0, true];
        ["fza_mplanner_lockSeats", [_heli, false], _heli] call CBA_fnc_targetEvent;
    };
};
