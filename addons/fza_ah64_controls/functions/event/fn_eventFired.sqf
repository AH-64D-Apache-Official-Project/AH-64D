/* ----------------------------------------------------------------------------
Function: fza_fnc_eventFired

Description:
    Event handler that handles any ammunition fired by the apache

    - Ensures correct number of rockets fired in salvo
    - Damages people holding on external stores if pylons fired
    - Checks for gun overheat

Parameters:
    Schema of the "fired" event handler.

Returns:
    Nothing

Examples:

Author:
    unknown, Snow(Dryden)
---------------------------------------------------------------------------- */
params["_heli", "_weapon", "_muzzle", "_mode", "_ammotype", "_magazine", "_missobj"];

// Every weapon is fired on the machine the turret is local to (fza_fnc_weaponFireExecute)
if !(_heli turretLocal [0]) exitWith {};
if (_weapon == "fza_ma_safe") exitWith {};

[_heli, _weapon, _missobj] call fza_fnc_weaponFireCount;

_this call fza_cannon_fnc_fired;
_this call fza_hydra_fnc_fired;

//Damages any outside occupants if wing stores used
{
    _x params ["_unit"];
    switch _weapon do {
        case (_x isKindOf "fza_hydra70"): {
            [_unit, 0.12, (selectRandom ["Head", "Body", "LeftArm", "RightArm", "LeftLeg", "RightLeg"]), "thermalburn", _unit] call ace_medical_fnc_addDamageToUnit;
            [_unit, 0.1] call ace_medical_fnc_adjustPainLevel;
        };
        case (_x isKindOf "fza_hellfire"): {{
                [_unit, 0.3, _x, "backblast", _unit] call ace_medical_fnc_addDamageToUnit;
            } forEach ["Head", "Body", "LeftArm", "RightArm", "LeftLeg", "RightLeg"];
            [_unit, 0.3] call ace_medical_fnc_adjustPainLevel;
        };
        case (_x isKindOf "fza_m230"): {
            [_unit, 0.1] call ace_medical_fnc_adjustPainLevel;
        };
    };  
}
forEach(crew _heli - [gunner _heli, driver _heli]);
