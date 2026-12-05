/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_fuelTanks

Description:
    The aircraft's HeliSim fuel tanks as the planner names them: fwd, aft and
    ctr for the internal tanks, aux for each auxiliary tank. A tank is fitted
    as HeliSim counts it: a removable one when installed, an aux one when its
    station carries an aux tank.

Parameters:
    _heli - The aircraft

Returns:
    Array: [variable name, capacity in kg, planner name, fitted] for each tank

Examples:
    [_heli] call fza_mplanner_fnc_fuelTanks

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli"];

private _stations = _heli getVariable ["bmkhs_stations", []];
private _mags = getPylonMagazines _heli;

private _tanks = (_heli getVariable ["bmkhs_fuelTanks", []]) apply {
    private _var = _x get "varName";
    private _name = (toLower (_var select [6])) regexReplace ["tank$", ""];
    [_var, _x get "capacity", _name, !(_x get "removable") || {_heli getVariable [_var + "Installed", false]}]
};
{
    private _pylons = (_stations param [(_x get "station") - 1, createHashMap]) getOrDefault ["pylons", []];
    private _fitted = _pylons findIf {["auxTank", _mags param [_x - 1, ""]] call BIS_fnc_inString} > -1;
    _tanks pushBack [_x get "varName", _x get "capacity", "aux", _fitted];
} forEach (_heli getVariable ["bmkhs_auxTanks", []]);

_tanks
