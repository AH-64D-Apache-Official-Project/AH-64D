/* ----------------------------------------------------------------------------
Function: fza_ihadss_fnc_init

Description:
    Initialize public variables on mission startup
    To set up information accessible by all crew members

Parameters:
     _heli - the helicopter upon which to execute the code

Returns:
    Nothing

Examples:
    [_heli] call fza_hellfire_fnc_init
    
Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_heli"];

if (!(_heli getVariable ["fza_ah64_ihadssInitialised", false]) && local _heli) then {
    _heli setVariable ["fza_ah64_ihadssInitialised", true, true];

    _heli setVariable ["fza_ah64_tadsStow",        true,    true];

    _heli setVariable ["fza_ah64_hmdfsmode",       "trans", true];
    _heli setVariable ["fza_ah64_monocleinbox",    true,    true];
    // NVS MODE per crew station, and the crew station NVS SELECT gave the TADS to (fza_ihadss_fnc_nvsState)
    _heli setVariable ["fza_ah64_nvsMode_plt",     0,       true];
    _heli setVariable ["fza_ah64_nvsMode_cpg",     0,       true];
    _heli setVariable ["fza_ah64_nvsTadsSeat",     "cpg",   true];

    // Radar altitude HI/LO (ft) are fixed until a FLT SET page sets them, the load factor limit (G) is unset; -1 hides the indication
    _heli setVariable ["fza_ah64_radAltHi",          200, true];
    _heli setVariable ["fza_ah64_radAltLo",          33,  true];
    _heli setVariable ["fza_ah64_loadFactorLimit",   -1,  true];
       
    _heli setVariable ["fza_ah64_tadsSelectedSensor",     "FLIR",    true];
    _heli setVariable ["fza_ah64_tadsSelectedFov",        0,       true];
    _heli setVariable ["fza_ah64_tadsA3ti",        false,   true];
    
    //Tads
    _heli setVariable ["fza_ah64_lmcConstant",            [0,0], true];
    _heli setVariable ["fza_ah64_LmcActive",              false, true];
    _heli setVariable ["fza_ah64_lmcPosition",            [],    true];
    _heli setVariable ["fza_ah64_lmcStartRange",          1000,    true];
    _heli setVariable ["fza_ah64_lmcRange",          1000,    true];
    _heli setVariable ["fza_ah64_iat",                IAT_IDLE, true];
    _heli setVariable ["fza_ah64_iatPolarity",        IAT_POL_AUTO, true];
};

[] spawn {
    //Once per machine, for every Apache; a dedicated server has no picture to change
    if (!hasInterface || {!isNil "fza_ah64_ihadssEffects"}) exitWith {};
    fza_ah64_ihadssEffects = true;
    // In this order, each at the first free priority from its own start and above the one before, so one taken by another
    // effect costs one try (the engine logs each), not one for every effect after it. 400 is already taken in a game with
    // CBA and ACE. The black screen sits above A3TI's effects (up to 2501), or its image shows in place of the failed picture.
    private _priority = 0;
    {
        _x params ["_var", "_name", "_start", "_effect"];
        _priority = _priority max _start;
        private _handle = -1;
        while {_handle < 0 && {_priority < _start + 100}} do {
            _handle = ppEffectCreate [_name, _priority];
            _priority = _priority + 1;
        };
        _handle ppEffectAdjust _effect;
        _handle ppEffectCommit 0;
        missionNamespace setVariable [_var, _handle];
    } forEach [
        ["fza_ah64_monoChromeEffect",      "colorCorrections", 401,  [0.95, 0.75, -0.05, [0.25, 0.25, 0.25, 0.0], [1, 1, 1, 0], [0.33, 0.33, 0.33, 0], [0, 0, 0, 0, 0, 0, 4]]],
        ["fza_ah64_flirResolutionEffect",  "Resolution",       401,  [360]],
        ["fza_ah64_dvoEffect",             "colorCorrections", 401,  [1.00, 0.95, -0.05, [0.0, 0.0, 0.0, 0.0], [1.0, 1.0, 1.0, 1.0], [0.55, 0.55, 0.55, 0], [0, 0, 0, 0, 0, 0, 4]]],
        ["fza_ah64_chromAberrationEffect", "ChromAberration",  401,  [0.0075, 0.0075, false]],
        // ["fza_ah64_flirLevelGainEffect",   "colorCorrections", 401,  [1, 1, 0, [0, 0, 0, 0], [1, 1, 1, 1], [0, 0, 0, 0]]],
        ["fza_ah64_blackScreenEffect",     "colorCorrections", 3000, [0, 0, 0, [0, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0]]]
    ];
};
