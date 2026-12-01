/* ----------------------------------------------------------------------------
Function: fza_weapons_fnc_damageApply
Description: Applies scripted warhead damage to the units this machine owns,
    through ACE medical when it is loaded, and suppresses AI.
Parameters: _victims    - array of [unit, wounds, damage, suppression]:
                          wounds is ACE's, an array of [body part, damage];
                          damage is used without ACE medical, 1 being lethal,
                          and 0 only suppresses; suppression defaults to 0
            _source     - aircraft that fired
            _instigator - crew member that fired
            _type       - ACE damage type
Returns: Nothing
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_victims", "_source", "_instigator", "_type"];

private _killer = [_instigator, _source] select (isNull _instigator);
private _ace    = !isNil "ace_medical_fnc_addDamageToUnit";
{
    _x params ["_unit", "_wounds", "_damage", ["_suppression", 0]];
    if (!local _unit || {!alive _unit}) then {continue};

    if (_suppression > 0 && {!isPlayer _unit}) then {
        _unit setSuppression ((getSuppression _unit + _suppression) min 1);
    };
    if (_damage <= 0 || {!isDamageAllowed _unit}) then {continue};

    if (_ace) then {
        if !(_unit getVariable ["ace_medical_allowDamage", true]) then {continue};
        {
            [_unit, _x # 1, _x # 0, _type, _killer] call ace_medical_fnc_addDamageToUnit;
        } forEach _wounds;
    } else {
        _unit setDamage [(damage _unit + _damage) min 1, true, _source, _instigator];
    };
} forEach _victims;
