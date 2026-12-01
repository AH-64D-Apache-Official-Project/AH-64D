/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_fragCover
Description: The share of fragments that get past what is between a burst and
    a point. People do not block them.
Parameters: _from    - the burst ASL
            _to      - the point ASL
            _ignore1 - object to ignore
            _ignore2 - (optional) another
Returns: 0 to 1
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_from", "_to", "_ignore1", ["_ignore2", objNull]];

private _pass = 1;
{
    _x params ["", "", "_object", "", "", ["_surface", ""]];
    if (_object isKindOf "CAManBase") then {continue};
    // Null is terrain
    private _lets = if (isNull _object) then {0} else {
        fza_hydra_coverShares getOrDefaultCall [_surface, {
            private _name  = toLowerANSI _surface;
            private _cover = HYDRA_FRAG_COVER;
            private _index = _cover findIf {(_x # 0) in _name};
            if (_index == -1) then {0} else {_cover # _index # 1}
        }, true]
    };
    _pass = _pass * _lets;
    if (_pass == 0) then {break};
} forEach lineIntersectsSurfaces [_from, _to, _ignore1, _ignore2, true, -1, "FIRE", "GEOM"];

_pass
