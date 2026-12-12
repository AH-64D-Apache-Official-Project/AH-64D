/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_payloadConfig
Description: A rocket's or submunition's fuze, fragments and pattern, from its
    CfgAmmo config, read once.
Parameters: _ammo - CfgAmmo class
Returns: [fuze, fragments, pattern]
    fuze      - [burst short of the set range (m), 0 with no fuze,
                burst height above the target (m), time from burst to impact (s),
                least and most range the fuze can be set to (m)]
    fragments - [[fragments per steradian, reach (m)] and its chance in turn,
                for selectRandomWeighted, [] with none, cone half-angle (deg),
                0 for all round, damage per hit, ACE damage type,
                [range it starts to fall at, range it stops at (m), share of
                it left there], whether body armour reduces it,
                [speed added at release (m/s), drag (-airFriction)] of a cone's
                submunition]
    pattern   - rows of [range, length, width] (m), [] for the engine's own
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_ammo"];

fza_hydra_payloadConfigs getOrDefaultCall [_ammo, {
    private _cfg     = configFile >> "CfgAmmo" >> _ammo;
    private _cone    = getNumber (_cfg >> "fza_fragCone");
    private _count   = getNumber (_cfg >> "fza_fragCount");
    private _radii   = getArray (_cfg >> "fza_fragRadii");
    private _falloff = getArray (_cfg >> "fza_fragFalloff");
    private _max     = getNumber (_cfg >> "fza_fuzeMaxRange");
    private _sources = [];
    if (_count > 0) then {
        private _solidAngle = [4 * pi, 2 * pi * (1 - cos _cone)] select (_cone > 0);
        _sources append [[_count / _solidAngle, getNumber (_cfg >> "fza_fragReach")], 1];
    };
    // A radius hits 90% of prone people in the open at its edge
    for "_i" from 0 to (count _radii - 2) step 2 do {
        private _radius = _radii # _i;
        _sources append [[-(ln 0.1) / HYDRA_AREA_PRONE * _radius ^ 2, _radius / HYDRA_FRAG_FULL], _radii # (_i + 1)];
    };
    [
        [
            getNumber (_cfg >> "fza_fuzeShort"),
            getNumber (_cfg >> "fza_fuzeHeight"),
            getNumber (_cfg >> "fza_fuzeFall"),
            getNumber (_cfg >> "fza_fuzeMinRange"),
            [1e6, _max] select (_max > 0)
        ],
        [
            _sources,
            _cone,
            getNumber (_cfg >> "fza_fragDamage"),
            getText (_cfg >> "fza_fragType"),
            [[0, 1, 1], _falloff] select (_falloff isNotEqualTo []),
            getNumber (_cfg >> "fza_fragArmour") > 0,
            [getNumber (_cfg >> "submunitionInitSpeed"), (-getNumber (configFile >> "CfgAmmo" >> getText (_cfg >> "submunitionAmmo") >> "airFriction")) max 0]
        ],
        getArray (_cfg >> "fza_pattern")
    ]
}, true]
