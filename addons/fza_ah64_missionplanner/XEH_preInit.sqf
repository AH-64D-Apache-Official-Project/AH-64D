private _cat = ["AH-64D Official Project", "Mission Planner"];

// Server settings: the server's values apply to every player
["fza_mplanner_rearmMode", "LIST",
    [(localize "STR_FZA_AH64_MPLANNER_REARM_MODE"), (localize "STR_FZA_AH64_MPLANNER_REARM_MODE_DESC")],
    _cat,
    [[0, 1, 2], ["Instant", "30 Seconds", "Per Item"], 1],
    1
] call CBA_fnc_addSetting;

["fza_mplanner_noAmmoSourceRequired", "CHECKBOX",
    [(localize "STR_FZA_AH64_MPLANNER_NO_AMMO_SOURCE_REQUIRED"), (localize "STR_FZA_AH64_MPLANNER_NO_AMMO_SOURCE_REQUIRED_DESC")],
    _cat, true, 1
] call CBA_fnc_addSetting;

["fza_mplanner_noFuelSourceRequired", "CHECKBOX",
    [(localize "STR_FZA_AH64_MPLANNER_NO_FUEL_SOURCE_REQUIRED"), (localize "STR_FZA_AH64_MPLANNER_NO_FUEL_SOURCE_REQUIRED_DESC")],
    _cat, true, 1
] call CBA_fnc_addSetting;

["fza_mplanner_sourceDistance", "SLIDER",
    [(localize "STR_FZA_AH64_MPLANNER_SOURCE_DISTANCE"), (localize "STR_FZA_AH64_MPLANNER_SOURCE_DISTANCE_DESC")],
    _cat, [5, 50, 25, 0], 1
] call CBA_fnc_addSetting;

["fza_mplanner_fuelRate", "SLIDER",
    [(localize "STR_FZA_AH64_MPLANNER_FUEL_RATE"), (localize "STR_FZA_AH64_MPLANNER_FUEL_RATE_DESC")],
    _cat, [1, 50, 8, 0], 1
] call CBA_fnc_addSetting;

["fza_mplanner_lockSeatsOnPylonChange", "CHECKBOX",
    [(localize "STR_FZA_AH64_MPLANNER_LOCK_SEATS"), (localize "STR_FZA_AH64_MPLANNER_LOCK_SEATS_DESC")],
    _cat, true, 1
] call CBA_fnc_addSetting;

["fza_mplanner_rearmNewPylons", "CHECKBOX",
    [(localize "STR_FZA_AH64_MPLANNER_REARM_NEW_PYLONS"), (localize "STR_FZA_AH64_MPLANNER_REARM_NEW_PYLONS_DESC")],
    _cat, true, 1
] call CBA_fnc_addSetting;

// The server changes the mission's saves (fza_mplanner_fnc_missionSave) and sends everyone the new list
["fza_mplanner_missionSave", {_this call fza_mplanner_fnc_missionSave}] call CBA_fnc_addEventHandler;
["fza_mplanner_missionSaves", {
    params ["_key", "_saves"];
    missionNamespace setVariable [_key, _saves];
    [_key] call fza_mplanner_fnc_savesChanged;
}] call CBA_fnc_addEventHandler;
["fza_mplanner_saveAnswer", {
    params ["_text", ["_level", ""], ["_key", ""]];
    [createHashMapFromArray [["type", "notice"], ["text", _text], ["level", _level]]] call fza_mplanner_fnc_pageEvent;
    if (_key != "") then {[_key] call fza_mplanner_fnc_savesChanged};
}] call CBA_fnc_addEventHandler;

// Whether the aircraft's owner has the gunner's turret too (fza_mplanner_fnc_applyRun)
["fza_mplanner_askReady", {
    params ["_heli", "_player"];
    ["fza_mplanner_ready", [local _heli && {_heli turretLocal [0]}], _player] call CBA_fnc_targetEvent;
}] call CBA_fnc_addEventHandler;
["fza_mplanner_ready", {
    params ["_ready"];
    fza_mplanner_ownerReady = _ready;
}] call CBA_fnc_addEventHandler;

// What another machine shows on the aircraft (fza_mplanner_fnc_loadoutShown), sent back to the asking machine through
// an object local to it, with the ask's number and the target's place in it
["fza_mplanner_askState", {
    params ["_heli", "_replyTo", "_id", "_index"];
    ["fza_mplanner_state", [_heli, _id, _index, [_heli] call fza_mplanner_fnc_loadoutState], _replyTo] call CBA_fnc_targetEvent;
}] call CBA_fnc_addEventHandler;
["fza_mplanner_state", {
    params ["_heli", "_id", "_index", "_state"];
    (_heli getVariable ["fza_mplanner_answers", []]) params [["_want", -1], ["_answers", []]];
    if (_id isEqualTo _want && {_index isEqualType 0} && {_index >= 0} && {_index < count _answers}) then {_answers set [_index, _state]};
}] call CBA_fnc_addEventHandler;

// Any pylon change made where the aircraft and the gunner's turret are local (Zeus, a script, the pylon check) locks
// the seats until it shows on another machine (fza_mplanner_fnc_pylonLock). Syncs of changes made elsewhere also fire
// the event, but never where both are local.
["fza_ah64base", "InitPost", {
    params ["_heli"];
    if (is3DEN || {_heli getVariable ["fza_mplanner_pylonHandler", false]}) exitWith {};
    _heli setVariable ["fza_mplanner_pylonHandler", true];
    // An engine event HEMTT 1.23 doesn't list
    private _event = "PylonChanged";
    _heli addEventHandler [_event, {
        params ["_heli"];
        if (local _heli && {_heli turretLocal [0]}) then {[_heli] call fza_mplanner_fnc_pylonLock};
    }];
}, true, [], true] call CBA_fnc_addClassEventHandler;

// The planner can be used from outside the aircraft, so everything that changes it runs where it is local

// Each tank's fuel in kg by the planner's names ([[name, kg], ...]), set where HeliSim runs and shared with every
// machine, so one that becomes the owner keeps the split. Aux fuel is spread over the fitted aux tanks by capacity.
// _done < 1 is a stopped step: that share of the way from the fuel aboard. A total alone gets HeliSim's own split.
["fza_mplanner_setFuel", {
    params ["_heli", "_want", ["_done", 1]];
    if (_want isEqualType 0) exitWith {
        private _cap = [_heli] call fza_ah64_helisim_fnc_fuelCapacity;
        if (_cap <= 0) exitWith {};
        private _from = (fuel _heli) * _cap;
        private _to = (_want min _cap) max 0;
        _heli setFuel (((_from + (_to - _from) * _done) / _cap) max 0 min 1);
        [_heli] call bmkhs_fnc_fuelSet;
    };
    _want = createHashMapFromArray _want;
    private _tanks = [_heli] call fza_mplanner_fnc_fuelTanks;
    private _auxCap = 0;
    {if ((_x # 2) == "aux" && {_x # 3}) then {_auxCap = _auxCap + (_x # 1)}} forEach _tanks;
    private _capacity = 0;
    private _total = 0;
    {
        _x params ["_var", "_cap", "_name", "_fitted"];
        private _from = _heli getVariable [_var + "Mass", 0];
        private _mass = 0;
        if (_fitted) then {
            _capacity = _capacity + _cap;
            private _to = switch (true) do {
                case !(_name in _want): {_from};
                case (_name == "aux"): {(_want get "aux") * _cap / _auxCap};
                default {_want get _name};
            };
            _mass = _from + (((_to min _cap) max 0) - _from) * _done;
        };
        _heli setVariable [_var + "Mass", _mass, true];
        _total = _total + _mass;
    } forEach _tanks;
    if (_capacity <= 0) exitWith {};
    _heli setVariable ["bmkhs_totFuelMass", _total, true];
    _heli setVariable ["bmkhs_maxTotFuelMass", _capacity, true];
    _heli setFuel ((_total / _capacity) max 0 min 1);
}] call CBA_fnc_addEventHandler;

["fza_mplanner_setGunAmmo", {
    params ["_heli", "_rounds"];
    _heli setAmmo ["fza_m230", _rounds];
}] call CBA_fnc_addEventHandler;

// Animating magazine_set_1200 doesn't run its onPhaseChanged, so the magazine is swapped as well
["fza_mplanner_swapGunMag", {
    params ["_heli", "_phase"];
    _heli animateSource ["magazine_set_1200", _phase, true];
    [_heli, _phase] call fza_fnc_weaponSwapM230Mag;
}] call CBA_fnc_addEventHandler;

// On the gunner's turret, as fza_fnc_weaponPylonCheckValid expects
["fza_mplanner_setPylon", {
    params ["_heli", "_pylon", "_magazine", "_count"];
    _heli setPylonLoadout [_pylon, _magazine, false, [0]];
    if (_magazine != "") then {_heli setAmmoOnPylon [_pylon, _count]};
    [_heli] call fza_mplanner_fnc_pylonWeapons;
}] call CBA_fnc_addEventHandler;

["fza_mplanner_animate", {
    params ["_heli", "_source", "_phase", ["_instant", false]];
    _heli animateSource [_source, _phase, _instant];
}] call CBA_fnc_addEventHandler;

// Sent after every change, so it runs once they have all been made
["fza_mplanner_finish", {
    params ["_heli", ["_restock", true]];
    _heli setVariable ["fza_mplanner_rearming", false];
    // With the turret elsewhere, a change here would be undone
    if (_heli turretLocal [0]) then {
        // Pylons the plan kept as they were are still on the pilot's turret if they were set there
        [_heli] call fza_mplanner_fnc_pylonTurrets;
        [_heli] call fza_fnc_weaponPylonCheckValid;
        // The check can change pylons too
        [_heli] call fza_mplanner_fnc_pylonWeapons;
    };
    [_heli] call bmkhs_fnc_massUpdate;
    if (_restock) then {[_heli] call fza_ase_fnc_restock};
}] call CBA_fnc_addEventHandler;

// Nobody gets in during an apply, as whoever takes the gunner's turret before its changes arrive undoes them.
// The seats' own locks are put back afterwards.
["fza_mplanner_lockSeats", {
    params ["_heli", "_lock"];
    if (!local _heli) exitWith {};
    private _was = _heli getVariable "fza_mplanner_seatLocks";
    private _turrets = allTurrets [_heli, true];
    private _cargo = (fullCrew [_heli, "cargo", true]) apply {_x # 2};
    if (_lock) then {
        if (isNil "_was") then {
            _heli setVariable ["fza_mplanner_seatLocks", [lockedDriver _heli, _turrets apply {_heli lockedTurret _x}, _cargo apply {_heli lockedCargo _x}], true];
        };
        _heli lockDriver true;
        {_heli lockTurret [_x, true]} forEach _turrets;
        _heli lockCargo true;
        ["fza_mplanner_watchApply", [_heli]] call CBA_fnc_serverEvent;
    } else {
        if (isNil "_was") exitWith {};
        // Anything unreadable in the saved locks counts as unlocked
        private _flag = {
            params ["_list", "_i"];
            private _v = if (_list isEqualType []) then {_list param [_i, false]} else {false};
            _v isEqualType false && {_v}
        };
        if !(_was isEqualType []) then {_was = []};
        _heli lockDriver ([_was, 0] call _flag);
        {_heli lockTurret [_x, [_was param [1, []], _forEachIndex] call _flag]} forEach _turrets;
        {_heli lockCargo [_x, [_was param [2, []], _forEachIndex] call _flag]} forEach _cargo;
        _heli setVariable ["fza_mplanner_seatLocks", nil, true];
    };
}] call CBA_fnc_addEventHandler;

// Once an apply's time is up, as when the player applying disconnects or its script stops: unlocks the seats until
// they are, and 10 seconds later clears the apply itself
["fza_mplanner_watchApply", {
    params ["_heli"];
    if (isNull _heli || {_heli getVariable ["fza_mplanner_applyWatch", false]}) exitWith {};
    _heli setVariable ["fza_mplanner_applyWatch", true];
    [_heli] spawn {
        params ["_heli"];
        private _expired = -1;
        private _next = 0;
        waitUntil {
            sleep 2;
            if (isNull _heli) exitWith {true};
            if (CBA_missionTime <= (_heli getVariable ["fza_mplanner_applyUntil", 0])) exitWith {_expired = -1; false};
            if (_expired < 0) then {_expired = CBA_missionTime};
            private _late = CBA_missionTime - _expired;
            private _by = _heli getVariable ["fza_mplanner_applyingBy", objNull];
            if (!isNull _by && {_late > 10}) then {
                _heli setVariable ["fza_mplanner_applyingBy", objNull, true];
                _heli setVariable ["fza_mplanner_rearming", false, true];
                _heli setVariable ["bmkhs_inputLockout", false, true];
                ["fza_mplanner_finish", [_heli, false], _heli] call CBA_fnc_targetEvent;
                _by = objNull;
            };
            private _locked = !isNil {_heli getVariable "fza_mplanner_seatLocks"};
            if (_locked && {CBA_missionTime >= _next}) then {
                ["fza_mplanner_lockSeats", [_heli, false], _heli] call CBA_fnc_targetEvent;
                _next = CBA_missionTime + ([0, 5] select (_late > 30));
            };
            !_locked && {isNull _by}
        };
        if (!isNull _heli) then {_heli setVariable ["fza_mplanner_applyWatch", false]};
    };
}] call CBA_fnc_addEventHandler;
