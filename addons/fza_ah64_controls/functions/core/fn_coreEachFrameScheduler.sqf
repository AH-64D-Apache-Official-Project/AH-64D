/* ----------------------------------------------------------------------------
Function: fza_fnc_coreEachFramescheduler
Description:
    Runs each frame's tasks on the helicopter the player is crewing
Parameters:
    _tasks - The functions to run, fza_ah64_eachFrameArray or fza_ah64_eachFrameLateArray
Returns:
    Nothing
Examples:
    --- Code
    [fza_ah64_eachFrameArray] call fza_fnc_coreEachFrameScheduler
    ---
Author:
    mattysmith22, Snow(Dryden), BradMick
---------------------------------------------------------------------------- */
if (!(isNil "fza_ah64_nopfsched")) exitWith {};
params ["_tasks"];
private _heli = vehicle player;

if !(alive _heli && (player == driver _heli || player == gunner _heli) && (vehicle player) isKindOf "fza_ah64base" && _heli getVariable ["fza_ah64_aircraftInitialised",false]) exitWith {};

{
    [_heli] call _x;
}
forEach _tasks;
