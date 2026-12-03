/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_fuelSync

Description:
    HeliSim only keeps the tank masses up to date where the aircraft is local.
    Elsewhere they are kept when they add up to the aircraft's fuel, as after
    the planner has shared each tank, and rebuilt by HeliSim from the fuel
    when they don't, as HeliSim does when the aircraft changes owner.

Parameters:
    _heli - The aircraft

Returns:
    Nothing

Examples:
    [_heli] call fza_mplanner_fnc_fuelSync

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli"];

if (local _heli) exitWith {};

private _capacity = 0;
private _mass = 0;
{
    _x params ["_var", "_cap", "", "_fitted"];
    if (_fitted) then {_capacity = _capacity + _cap};
    _mass = _mass + (_heli getVariable [_var + "Mass", 0]);
} forEach ([_heli] call fza_mplanner_fnc_fuelTanks);

if (_capacity <= 0 || {abs ((fuel _heli) - _mass / _capacity) > 0.01}) then {
    [_heli] call bmkhs_fnc_fuelSet;
};
