/* ----------------------------------------------------------------------------
Function: fza_weapons_fnc_damageApply
Description: Applies scripted warhead damage to the units this machine owns, a
    few wounds a frame: ACE medical takes about a millisecond for each.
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
#include "\fza_ah64_controls\headers\systemConstants.h"
params ["_victims", "_source", "_instigator", "_type"];

fza_weapons_damageJobs append (_victims apply {[_x, _source, _instigator, _type]});

if (fza_weapons_damagePfh != -1 || {fza_weapons_damageJobs isEqualTo []}) exitWith {};
fza_weapons_damagePfh = [{
    private _left = DAMAGE_WOUNDS_PER_FRAME;
    while {_left > 0 && {fza_weapons_damageJobs isNotEqualTo []}} do {
        _left = _left - ((fza_weapons_damageJobs deleteAt 0) call fza_weapons_fnc_damageUnit);
    };
    if (fza_weapons_damageJobs isEqualTo []) then {
        [fza_weapons_damagePfh] call CBA_fnc_removePerFrameHandler;
        fza_weapons_damagePfh = -1;
    };
}] call CBA_fnc_addPerFrameHandler;
