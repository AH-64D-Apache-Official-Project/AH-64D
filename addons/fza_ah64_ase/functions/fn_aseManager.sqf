/* ----------------------------------------------------------------------------
Function: fza_ase_fnc_aseManager


Description:
    Handles all ASE systems on the aircraft

Parameters:
    heli: Object - Vehicle the event handler is assigned to

Returns:
    Nothing

Examples:
    [_heli] call fza_ase_fnc_aseManager

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_ase\headers\ase.h"
params ["_heli"];

if (player != driver _heli && player != gunner _heli) exitWith {};

// The RLWR, LWR and MWS are worked out on the machine that decides for the aircraft, as the RFI and the CMDS are, and
// shared from there, so both crew stations show and announce the same threats at the same bearings
private _owner = ASE_OWNER(_heli);

// Missiles and rockets are listed as they are created while this machine decides for the aircraft
// (fza_ase_fnc_munitionInit); any already in flight when that starts are found once
if (_owner) then {
    if (isNil "fza_ase_munitionEh") then {call fza_ase_fnc_munitionInit;};
    if (CBA_missionTime >= fza_ase_munitionTrackUntil) then {
        {fza_ase_munitions set [hashValue _x, _x];} forEach nearestObjects [_heli, ["missilebase", "rocketbase"], ASE_MWS_RANGE];
    };
    fza_ase_munitionTrackUntil = CBA_missionTime + ASE_MUNITION_TRACK_HOLD;
};

private _deltaTime = ["ase_deltaTime"] call BIS_fnc_deltaTime;
private _dcBusOn   = _heli getVariable ["bmkhs_dcBusOn", false];
private _hidas     = ASE_HIDAS(_heli);

// HIDAS has no power switches: its RLWR and MWS come on with the DC bus
if (_hidas && _dcBusOn) then {
    if (_heli getVariable ["fza_ah64_ase_rlwrPwr", ASE_RLWR_STATE_OFF] != ASE_RLWR_STATE_ON) then {_heli setVariable ["fza_ah64_ase_rlwrPwr", ASE_RLWR_STATE_ON];};
    if (_heli getVariable ["fza_ah64_ase_msnEquipPwr", ASE_MSNEQUIP_STATE_OFF] != ASE_MSNEQUIP_STATE_ON) then {_heli setVariable ["fza_ah64_ase_msnEquipPwr", ASE_MSNEQUIP_STATE_ON];};
    _heli setVariable ["fza_ah64_ase_hidasPowered", true];
};
if (!_hidas && {_heli getVariable ["fza_ah64_ase_hidasPowered", false]}) then {
    _heli setVariable ["fza_ah64_ase_hidasPowered", false];
    _heli setVariable ["fza_ah64_ase_rlwrPwr", ASE_RLWR_STATE_OFF];
    _heli setVariable ["fza_ah64_ase_msnEquipPwr", ASE_MSNEQUIP_STATE_OFF];
};

private _rlwrPwr   = _heli getVariable ["fza_ah64_ase_rlwrPwr", ASE_RLWR_STATE_OFF];
private _aseUpdateTime = _heli getVariable ["fza_ah64_ase_updateTimer", 0];
private _mwsPwr   = (_heli animationPhase "msn_equip_british" == 1 && _heli getVariable ["fza_ah64_ase_msnEquipPwr", ASE_MSNEQUIP_STATE_OFF] == ASE_MSNEQUIP_STATE_ON);

if (_dcBusOn) then {
    [_heli, _deltaTime] call fza_ase_fnc_irJam;
    if ((_aseUpdateTime + (1 / 5)) - CBA_missionTime < 0) then {
        _heli setVariable ["fza_ah64_ase_updateTimer", CBA_missionTime];

        // The RLWR's bearings are rough: each threat is off by its own error, kept while it is shown or dimmed
        private _errs = _heli getVariable "fza_ah64_ase_rlwrErr";
        if (isNil "_errs") then {
            _errs = createHashMap;
            _heli setVariable ["fza_ah64_ase_rlwrErr", _errs];
        };

        private _picture = [];
        if (_owner) then {
            private _munitions = [];
            private _gone = [];
            {
                if (isNull _y) then {_gone pushBack _x; continue;};
                if (_heli distance _y <= ASE_MWS_RANGE) then {_munitions pushBack _y;};
            } forEach fza_ase_munitions;
            {fza_ase_munitions deleteAt _x;} forEach _gone;
            [_heli, _munitions] call fza_ase_fnc_mws params [["_mwsObjects", []], "", ["_mwsDeclared", []]];
            if !_mwsPwr then {_mwsObjects = []; _mwsDeclared = [];};
            // A missile the MWS shows replaces its launcher's launch symbol on the RLWR
            private _mwsShown = _mwsObjects apply {_x # 1};
            [_heli] call fza_ase_fnc_rwr params [["_rwrObjects", []], ["_rwrAudio", []]];
            _rwrObjects = _rwrObjects select {(_x # 0) != ASE_LNC || {!((_x # 1) in _mwsShown)}};
            [_heli, _munitions, _mwsShown] call fza_ase_fnc_lwr params [["_lwrObjects", []], ["_lwrAudio", []]];
            if (_rlwrPwr == ASE_RLWR_STATE_OFF) then {_lwrObjects = []; _rwrObjects = []; _rwrAudio = []; _heli setVariable ["fza_ah64_ase_rlwrLast", nil];};
            if (_hidas) then {[_heli, _mwsDeclared] call fza_ase_fnc_cmds;};

            // The RLWR shows up to ASE_RLWR_MAX threats: by mode, those detected before those no longer detected, then
            // nearest. Only those shown are announced.
            private _rlwrObjects = _rwrObjects + _lwrObjects;
            private _order = [];
            {
                _x params ["_state", "_object", "", ["_ghost", false]];
                _order pushBack [-_state, [0, 1] select _ghost, _heli distance _object, _forEachIndex];
            } forEach _rlwrObjects;
            _order sort true;
            _rlwrObjects = (_order select [0, ASE_RLWR_MAX]) apply {_rlwrObjects # (_x # 3)};
            private _sources = _rlwrObjects apply {_x param [4, objNull]};
            _rwrAudio = _rwrAudio select {(_x # 0) in _sources};
            private _audio = _rwrAudio + _lwrAudio;

            // A new threat's error is rolled here. Every error still held is shared, a launcher's too while the MWS shows
            // its missile, for the launch voice (fza_ase_fnc_missileWarning).
            {
                if !(_x isEqualType objNull && {!isNull _x}) then {continue;};
                private _source = _x;
                private _entry = _errs getOrDefaultCall [hashValue _source, {[random [-ASE_RLWR_BEARING_ERR, 0, ASE_RLWR_BEARING_ERR], 0, _source]}, true];
                _entry set [1, CBA_missionTime];
            } forEach (_sources + (_audio apply {_x # 0}));
            private _stale = [];
            {if (CBA_missionTime - (_y # 1) > ASE_RLWR_DROP_TIME) then {_stale pushBack _x;};} forEach _errs;
            {_errs deleteAt _x;} forEach _stale;
            private _errList = [(values _errs) apply {[_x param [2, objNull], _x # 0]}, [], {_x # 1}] call BIS_fnc_sortBy;

            _picture = [_rlwrObjects, _mwsObjects, _audio, _errList];
            [_heli, "fza_ah64_ase_picture", _picture] call fza_fnc_updateNetworkGlobal;
        } else {
            _picture = _heli getVariable ["fza_ah64_ase_picture", []];
            _errs = createHashMap;
            {
                _x params [["_source", objNull], ["_err", 0]];
                if (_source isEqualType objNull && {!isNull _source}) then {_errs set [hashValue _source, [_err, CBA_missionTime]];};
            } forEach (_picture param [3, []]);
            _heli setVariable ["fza_ah64_ase_rlwrErr", _errs];
        };
        _picture params [["_rlwrObjects", []], ["_mwsObjects", []], ["_audio", []]];

        // A missile or rocket another machine reports can be gone here already
        private _here = {
            private _at = _x # 1;
            !(_at isEqualType objNull) || {!isNull _at}
        };
        _rlwrObjects = _rlwrObjects select _here;
        _mwsObjects  = _mwsObjects select _here;

        // Each symbol and voice put where its source's error says
        private _errOf = {
            params ["_source"];
            if !(_source isEqualType objNull && {!isNull _source}) exitWith {0};
            (_errs getOrDefault [hashValue _source, [0]]) # 0
        };
        private _offBy = {
            params ["_target", "_err"];
            _heli getPos [_heli distance2D _target, (_heli getDir _target) + _err]
        };
        _rlwrObjects = _rlwrObjects apply {
            private _record = +_x;
            _record set [1, [_x # 1, [_x param [4, objNull]] call _errOf] call _offBy];
            _record
        };
        // A dimmed threat's entry is the RLWR's own copy (fza_ase_fnc_rwr)
        _audio = _audio apply {
            _x params ["_object", "_state", "_soundclass", ["_at", _x # 0]];
            [_object, _state, _soundclass, [_at, [_object] call _errOf] call _offBy]
        };

        // Missiles the other machine reports are announced here too (fza_ase_fnc_missileWarning keeps it to once). An
        // RLWR launch record has the missile first and its launcher as the source; an LWR one has the launcher twice.
        if (!_owner) then {
            private _announced = _heli getVariable ["fza_ah64_ase_mslAnnounced", []];
            {
                private _missile = _x # 1;
                if (_missile isEqualType objNull && {!isNull _missile} && {!(_missile in _announced)}) then {[_heli, objNull, _missile] spawn fza_ase_fnc_missileWarning;};
            } forEach (_mwsObjects + ((_picture param [0, []]) select {(_x # 0) == ASE_LNC && {(_x # 1) isNotEqualTo (_x param [4, objNull])}}));
        };

        _heli setVariable ["fza_ah64_ase_objects", _rlwrObjects + _mwsObjects];
        _heli setVariable ["fza_ah64_ase_rlwrcount", {!(_x param [3, false])} count _rlwrObjects];
        [_heli, _audio] call fza_ase_fnc_audioController;
        [_heli] call fza_ase_fnc_rJam;
    };
};

[_heli] call fza_ase_fnc_rfi;

// Every frame without power, so written only when they differ
if !_dcBusOn then {
    if (_heli getVariable ["fza_ah64_ase_chaffState", ASE_CHAFF_STATE_SAFE] != ASE_CHAFF_STATE_SAFE) then {
        _heli setVariable ["fza_ah64_ase_chaffState", ASE_CHAFF_STATE_SAFE];
    };
    if (_rlwrPwr != ASE_RLWR_STATE_OFF) then {_heli setVariable ["fza_ah64_ase_rlwrPwr", ASE_RLWR_STATE_OFF];};
    if !(isNil {_heli getVariable "fza_ah64_ase_rlwrLast"}) then {_heli setVariable ["fza_ah64_ase_rlwrLast", nil];};
    if (_heli getVariable ["fza_ah64_ase_rJamMode", ASE_RJAM_STATE_OFF] != ASE_RJAM_STATE_OFF) then {
        _heli setVariable ["fza_ah64_ase_rJamMode", ASE_RJAM_STATE_OFF, true];
    };
    _heli setVariable ["fza_ah64_ase_rJamXmit", false];
    // Tells radios in front of it it has stopped, if it was transmitting when the power went
    if ((_heli getVariable ["fza_ah64_ase_rJamXmitStamp", -1e9]) > -1) then {[_heli] call fza_ase_fnc_rJam;};
};
