/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_patternNext
Description: Moves a rocket to a random point of its pattern, where its next
    submunition is made. Other machines are only sent where each was made, so
    moving one afterwards would only be seen on this machine.
Parameters: _rocket - the rocket, local, with its pattern set (fza_hydra_fnc_fuzeBurst)
Returns: Nothing
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_rocket"];

private _spread = _rocket getVariable ["fza_hydra_pattern", []];
if (_spread isEqualTo []) exitWith {};
_spread params ["_burst", "_along", "_across"];

private _out    = sqrt (random 1);
private _around = random 360;
_rocket setPosASL (_burst vectorAdd (_along vectorMultiply (_out * cos _around)) vectorAdd (_across vectorMultiply (_out * sin _around)));
