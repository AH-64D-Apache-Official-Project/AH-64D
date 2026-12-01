/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_fragArmour
Description: The armour at a random place on a body part, as ACE medical counts
    it: damage is divided by it.
Parameters: _unit - the person
            _part - ACE body part
Returns: Armour, that of bare skin when ACE medical does not give it
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_unit", "_part"];

if (isNil "ace_medical_engine_fnc_getHitpointArmor") exitWith {HYDRA_ARMOUR_SKIN};

private _hitPoint = switch (_part) do {
    case "Head": {selectRandomWeighted ["HitHead", 0.5, "HitFace", 0.3, "HitNeck", 0.2]};
    case "Body": {selectRandomWeighted ["HitChest", 0.35, "HitDiaphragm", 0.25, "HitAbdomen", 0.2, "HitPelvis", 0.2]};
    default {"Hit" + _part};
};
private _armour = [[_unit, _hitPoint] call ace_medical_engine_fnc_getHitpointArmor] param [0, HYDRA_ARMOUR_SKIN];

if (_armour isEqualType 0) then {_armour max 1} else {HYDRA_ARMOUR_SKIN}
