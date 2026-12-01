/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_fragVehicle
Description: The tyres and glass of a vehicle that fragments hit. The glass of
    an armoured one holds, and its tyres take more.
Parameters: _veh      - the vehicle
            _emitters - bursts, see fza_hydra_fnc_fragField
            _frag     - fragments, see fza_hydra_fnc_payloadConfig
Returns: Array of [hit point index, damage], for fza_weapons_fnc_damageVehicle
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_veh", "_emitters", "_frag"];

if (!alive _veh) exitWith {[]};

private _centre  = aimPos _veh;
private _density = 0;
{
    _x params ["_perMetre", "_burst"];
    _density = _density + _perMetre * ([_emitters # _burst # 0, _centre, _veh] call fza_hydra_fnc_fragCover);
} forEach (([_centre, _emitters, _frag # 1] call fza_hydra_fnc_fragDensity) select [0, HYDRA_FRAG_EMITTERS]);
if (_density < 0.02) exitWith {[]};

// Trucks have as much armor in their config as armoured cars
private _armoured = !(_veh isKindOf "Truck_F") && {getNumber (configOf _veh >> "armor") >= HYDRA_VEHICLE_ARMOURED};
(getAllHitPointsDamage _veh) params [["_names", []], ["_selections", []], ["_damages", []]];
private _parts = [];
{
    private _name  = toLowerANSI _x;
    private _wheel = "wheel" in _name;
    if (!_wheel && {_armoured || {!("glass" in _name)}}) then {continue};
    if (_selections # _forEachIndex == "" || {_damages # _forEachIndex >= 1}) then {continue};

    private _hits = [_density * ([HYDRA_AREA_GLASS, HYDRA_AREA_TYRE] select _wheel)] call fza_hydra_fnc_fragHits;
    if (_hits > 0) then {
        _parts pushBack [_forEachIndex, (_hits * ([0.5, 1] select (_wheel && !_armoured))) min 1];
    };
} forEach _names;

_parts
