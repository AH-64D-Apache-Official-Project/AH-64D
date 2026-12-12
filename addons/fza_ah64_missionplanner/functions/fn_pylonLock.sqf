/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_pylonLock

Description:
    Locks every seat after a pylon change made where the aircraft and the
    gunner's turret are local (Zeus, a script, the pylon check), until it
    shows on the other machines (fza_mplanner_fnc_loadoutShown): whoever takes
    the gunner's turret before a change arrives brings their machine's older
    pylons. A seat unlocked meanwhile by anything else is locked again. The
    lock always ends 15 seconds after the last change, and 30 seconds after
    it was taken; if this machine stops or loses the aircraft, the server
    unlocks the seats within 20 seconds. An apply locks the seats itself. Off
    with the lock seats setting.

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

if (isNull _heli || {!(missionNamespace getVariable ["fza_mplanner_lockSeatsOnPylonChange", true])}) exitWith {};
if (!isNull (_heli getVariable ["fza_mplanner_applyingBy", objNull])) exitWith {};
_heli setVariable ["fza_mplanner_pylonChangeAt", diag_tickTime];
if (_heli getVariable ["fza_mplanner_pylonLocked", false]) exitWith {};
_heli setVariable ["fza_mplanner_pylonLocked", true];
// The server unlocks the seats once this lapses, as when this machine leaves
_heli setVariable ["fza_mplanner_applyUntil", CBA_missionTime + 20, true];
["fza_mplanner_lockSeats", [_heli, true], _heli] call CBA_fnc_targetEvent;

_heli spawn {
    private _heli = _this;
    private _from = diag_tickTime;
    waitUntil {
        uiSleep 0.5;
        if (isNull _heli || {!local _heli}) exitWith {true};
        if (isNull (_heli getVariable ["fza_mplanner_applyingBy", objNull])) then {
            private _open = !lockedDriver _heli
                || {(allTurrets [_heli, true]) findIf {!(_heli lockedTurret _x)} != -1}
                || {(fullCrew [_heli, "cargo", true]) findIf {!(_heli lockedCargo (_x # 2))} != -1};
            if (_open) then {["fza_mplanner_lockSeats", [_heli, true], _heli] call CBA_fnc_targetEvent};
            if (CBA_missionTime + 10 > (_heli getVariable ["fza_mplanner_applyUntil", 0])) then {
                _heli setVariable ["fza_mplanner_applyUntil", CBA_missionTime + 20, true];
            };
        };
        private _quiet = diag_tickTime - (_heli getVariable ["fza_mplanner_pylonChangeAt", 0]);
        _quiet > 15 || {diag_tickTime - _from > 30} || {_quiet > 0.5 && {[_heli, _heli] call fza_mplanner_fnc_loadoutShown}}
    };
    if (isNull _heli) exitWith {};
    _heli setVariable ["fza_mplanner_pylonLocked", false];
    // Another machine has the aircraft now: its own lock or the server unlocks the seats
    if (!local _heli) exitWith {};
    // An apply started meanwhile unlocks the seats itself. The server's deadline is left to lapse: set to 0 here, it
    // could end an apply starting at the same moment.
    if (isNull (_heli getVariable ["fza_mplanner_applyingBy", objNull])) then {
        ["fza_mplanner_lockSeats", [_heli, false], _heli] call CBA_fnc_targetEvent;
    };
};
